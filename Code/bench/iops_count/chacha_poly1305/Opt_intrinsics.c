#include "chacha_poly1305.h"

#include <stdint.h>
#include <stddef.h>

#ifndef CHUNK_SIZE
/*
 * Must match the CHUNK_SIZE used in chacha20_poly1305_aead_opt_intrinsics.
 * If CHUNK_SIZE is already defined in chacha_poly1305.h, this fallback is ignored.
 */
#define CHUNK_SIZE (1u << 20)
#endif

static uint64_t poly_bytes_iops(uint64_t len) {
    /*
       poly1305_process_bytes(len)

       Per 64-byte block:
         poly1305_process_64 = 100
         i += 64              = 1
         total                = 101

       Per remaining full 16-byte block:
         poly1305_process_block_128 = 25
         i += 16                   = 1
         total                     = 26

       Final partial block:
         poly1305_process_block_128 = 25
    */
    return (len / 64u) * 101u
         + ((len % 64u) / 16u) * 26u
         + ((len % 16u) ? 25u : 0u);
}

static uint64_t chunk_iops(uint64_t len) {
    /*
       Work for one AEAD plaintext/ciphertext chunk of length len.

       Chunk bookkeeping:
         remaining   = ptxt_size - offset              -> 1
         chunk_end   = chunk_start + chunk_len         -> 1
         avx2_end    = chunk_start + (chunk_len & ~511)-> 2
         scalar_end  = chunk_start + (chunk_len & ~63) -> 2
         total                                           6

       AVX2 loop per 512 bytes:
         chacha20_blocks8_avx2 = 13448
         offset += 512         = 1
         c12 += 8              = 1
         total                 = 13450

       Scalar loop per 64 bytes:
         chacha20_block_scalar_fast = 1952
         offset += 64              = 1
         c12++                     = 1
         total                     = 1954

       Partial tail:
         rem = chunk_end - offset           = 1
         chacha20_keystream_block_scalar    = 1936
         byte loop: rem XORs + rem i++      = 2 * rem
         c12++                              = 1
         total                              = 1938 + 2 * rem

       Ciphertext authentication:
         poly1305_process_bytes(out + chunk_start, chunk_len, ...)
         = poly_bytes_iops(len)
    */
    const uint64_t avx2_blocks = len / 512u;
    const uint64_t scalar_blocks = (len % 512u) / 64u;
    const uint64_t rem = len % 64u;

    const uint64_t bookkeeping_work = 6u;
    const uint64_t avx2_work = avx2_blocks * 13450u;
    const uint64_t scalar_work = scalar_blocks * 1954u;
    const uint64_t partial_work = rem ? (1938u + 2u * rem) : 0u;
    const uint64_t poly_work = poly_bytes_iops(len);

    return bookkeeping_work
         + avx2_work
         + scalar_work
         + partial_work
         + poly_work;
}

uint64_t chacha_poly1305_aead_opt_intrinsics_iops(
    size_t ptxt_size,
    size_t aad_len
) {
    const uint64_t p = (uint64_t)ptxt_size;
    const uint64_t a = (uint64_t)aad_len;

    /*
       Fixed work outside the chunk loop:

         chacha20_keystream_block_scalar for Poly1305 one-time key = 1936
         r clamp                                                    = 1
         mask65 = (1 << 65) - 1                                     = 2
         pow63 = 1 << 63                                            = 1
         pr0 = r & mask65                                           = 1
         pr1 = r >> 65                                              = 1
         final Poly1305 length block                                = 25
         final reduction/add s                                      = 5

       Total fixed work = 1972
    */
    const uint64_t fixed_work = 1972u;

    /*
       AAD authentication:

         if (aad_len > 0) comparison is not counted.
         poly_bytes_iops(0) = 0, so no explicit branch is needed here.
    */
    const uint64_t aad_work = poly_bytes_iops(a);

    /*
       Plaintext encryption + immediate ciphertext authentication,
       processed in chunks of CHUNK_SIZE.
    */
    const uint64_t full_chunks = p / (uint64_t)CHUNK_SIZE;
    const uint64_t tail_chunk = p % (uint64_t)CHUNK_SIZE;

    const uint64_t chunk_work =
          full_chunks * chunk_iops((uint64_t)CHUNK_SIZE)
        + (tail_chunk ? chunk_iops(tail_chunk) : 0u);

    return fixed_work + aad_work + chunk_work;
}