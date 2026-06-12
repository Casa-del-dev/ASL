#include "chacha_poly1305.h"
//assume little-endian for this implementation, as specified by the RFC

/*
Basic_opt.c
1. Code motion: moved loop-invariant Poly1305 constants outside the loop.
2. Scalar replacement: kept reused state and accumulator values in local variables.
3. Reduced instruction count: replaced manual byte packing/unpacking with memcpy.
4. Wider scalar operations: processed full ChaCha20 blocks as 32-bit words instead of bytes.
5. Reduced temporary memory: avoided unnecessary byte buffers where possible.
6. Loop simplification: removed unnecessary partial-block handling after padding.

Aliasing.c
1. Code motion: moved loop-invariant ChaCha20 state words and Poly1305 constants outside hot loops.
2. Scalar replacement: replaced working_state[16] with x0...x15 register-friendly locals.
3. Hot-loop memcpy removal: removed per-block memcpy between cipher, working_state, and out.
4. Noalias pointers: added restrict so the compiler can assume plaintext and out do not overlap.
5. Scalar state constants: replaced repeated cipher[16] memory accesses with c0...c15 locals.
6. Scalar counter: replaced cipher[12]++ with local c12++.
7. Direct block output: writes encrypted 32-bit words directly to out.
8. Safe 32-bit loads/stores: replaced uint8_t* to uint32_t* casts with load32_le/store32_le.
9. Loop cleanup: replaced cycles/remainder logic with full_blocks_size and one partial-block path.
10. Keystream helper: added raw ChaCha20 block generation for the Poly1305 counter-0 key.
11. Correct AEAD counters: uses counter 0 for Poly1305 key and counter 1 for encryption.
12. Streaming Poly1305: process AAD/ciphertext/lengths directly instead of building mac_data.
13. Heap-buffer removal: removed calloc/free and the temporary padded MAC buffer.
14. Extra-copy elimination: Poly1305 reads ciphertext directly from out instead of copying it first.
15. Stack length block: builds aad_len || ciphertext_len in a 16-byte stack buffer.

Advanced_opt.c
1. Streaming Poly1305: process AAD/ciphertext/lengths directly instead of building mac_data.
2. Heap-buffer removal: removed calloc/free and the temporary padded MAC buffer.
3. Extra-copy elimination: Poly1305 reads ciphertext directly from out instead of copying it first.
4. Scalar ChaCha state: replaced working_state[16] with x0...x15 register-friendly locals.
5. Hot-loop memcpy removal: removed per-block memcpy between cipher, working_state, and out.
6. Noalias pointers: added restrict so the compiler can assume plaintext and out do not overlap.
7. Scalar counter/state constants: replaced cipher[16] memory accesses with c0...c15 and c12++.
8. Partial-block cleanup: generate keystream and XOR remaining bytes directly.
9. Manual round unroll: expanded the 10 ChaCha double-round loop to reduce loop overhead.

NEW
1. Key context precompute: c0...c11 are loaded once into chacha20_key_ctx and reused across messages.
2. Removed per-message key loading: AEAD function reads precomputed key words from ctx instead of parsing key bytes.
3. Scalar 2-block interleaving: processes two independent ChaCha20 blocks per loop using scalar variables.
4. Improved instruction-level parallelism: interleaves operations from two blocks to expose independent work to the CPU.
5. Two-block counter step: encryption loop increments c12 by 2 for each 128-byte interleaved iteration.
6. Scalar fallback block: handles one remaining 64-byte block with the existing scalar block function.
7. Partial-block fallback: final non-64-byte tail still uses keystream generation plus byte XOR.

EXPERIMENTAL ON TIGER LAKE
1. Poly1305 key context: precompute clamped r, s, pr0, pr1 immediately after generating the counter-0 block.
2. Special-case aad_len == 0: skip AAD processing path entirely for the common no-AAD case.
3. Special-case aligned full blocks: use a fast path when ptxt_size is a multiple of 64 and 16.
4. Reduce Poly1305 helper call overhead: inline/process full 16-byte blocks in the main Poly1305 loops.
5. Improve Poly1305 representation: switch from 65-bit limbs to a more standard 26-bit or 44-bit limb layout.
6. Benchmark unrolled vs looped ChaCha: keep whichever gives fewer cycles on Tiger Lake.
7. Avoid restrict if in-place needed: create a separate inplace version instead of weakening this fast noalias version.
*/

#include <stdint.h>
#include <stddef.h>
#include <string.h>

#if defined(__GNUC__) || defined(__clang__)
#define FORCE_INLINE static inline __attribute__((always_inline))
#else
#define FORCE_INLINE static inline
#endif

FORCE_INLINE uint32_t rotl32(uint32_t x, int n) {
    return (x << n) | (x >> (32 - n));
}

FORCE_INLINE uint32_t load32_le(const uint8_t *p) {
    uint32_t x;
    memcpy(&x, p, sizeof(x));
    return x;
}

FORCE_INLINE void store32_le(uint8_t *p, uint32_t x) {
    memcpy(p, &x, sizeof(x));
}

FORCE_INLINE void store64_le(uint8_t *p, uint64_t x) {
    memcpy(p, &x, sizeof(x));
}

void chacha20_key_ctx_init(chacha20_key_ctx *ctx, const uint8_t key[32]) {
    ctx->c0  = 0x61707865;
    ctx->c1  = 0x3320646e;
    ctx->c2  = 0x79622d32;
    ctx->c3  = 0x6b206574;

    ctx->c4  = load32_le(key +  0);
    ctx->c5  = load32_le(key +  4);
    ctx->c6  = load32_le(key +  8);
    ctx->c7  = load32_le(key + 12);
    ctx->c8  = load32_le(key + 16);
    ctx->c9  = load32_le(key + 20);
    ctx->c10 = load32_le(key + 24);
    ctx->c11 = load32_le(key + 28);
}

#define QR_AB(a, b, c, d) do { \
    a += b; d ^= a; d = rotl32(d, 16); \
    c += d; b ^= c; b = rotl32(b, 12); \
    a += b; d ^= a; d = rotl32(d, 8);  \
    c += d; b ^= c; b = rotl32(b, 7);  \
} while (0)

#define CHACHA_DOUBLE_ROUND_2BLOCK() do { \
    QR_AB(a0, a4, a8,  a12);  QR_AB(b0, b4, b8,  b12);  \
    QR_AB(a1, a5, a9,  a13);  QR_AB(b1, b5, b9,  b13);  \
    QR_AB(a2, a6, a10, a14);  QR_AB(b2, b6, b10, b14);  \
    QR_AB(a3, a7, a11, a15);  QR_AB(b3, b7, b11, b15);  \
    \
    QR_AB(a0, a5, a10, a15);  QR_AB(b0, b5, b10, b15);  \
    QR_AB(a1, a6, a11, a12);  QR_AB(b1, b6, b11, b12);  \
    QR_AB(a2, a7, a8,  a13);  QR_AB(b2, b7, b8,  b13);  \
    QR_AB(a3, a4, a9,  a14);  QR_AB(b3, b4, b9,  b14);  \
} while (0)

#define CHACHA20_ROUNDS_2BLOCK() do { \
    CHACHA_DOUBLE_ROUND_2BLOCK(); \
    CHACHA_DOUBLE_ROUND_2BLOCK(); \
    CHACHA_DOUBLE_ROUND_2BLOCK(); \
    CHACHA_DOUBLE_ROUND_2BLOCK(); \
    CHACHA_DOUBLE_ROUND_2BLOCK(); \
    CHACHA_DOUBLE_ROUND_2BLOCK(); \
    CHACHA_DOUBLE_ROUND_2BLOCK(); \
    CHACHA_DOUBLE_ROUND_2BLOCK(); \
    CHACHA_DOUBLE_ROUND_2BLOCK(); \
    CHACHA_DOUBLE_ROUND_2BLOCK(); \
} while (0)

#define QR(a, b, c, d) do { \
    a += b; d ^= a; d = rotl32(d, 16); \
    c += d; b ^= c; b = rotl32(b, 12); \
    a += b; d ^= a; d = rotl32(d, 8);  \
    c += d; b ^= c; b = rotl32(b, 7);  \
} while (0)

#define CHACHA_DOUBLE_ROUND() do { \
    QR(x0, x4, x8,  x12); \
    QR(x1, x5, x9,  x13); \
    QR(x2, x6, x10, x14); \
    QR(x3, x7, x11, x15); \
    \
    QR(x0, x5, x10, x15); \
    QR(x1, x6, x11, x12); \
    QR(x2, x7, x8,  x13); \
    QR(x3, x4, x9,  x14); \
} while (0)

#define CHACHA20_ROUNDS_SCALAR() do { \
    CHACHA_DOUBLE_ROUND(); \
    CHACHA_DOUBLE_ROUND(); \
    CHACHA_DOUBLE_ROUND(); \
    CHACHA_DOUBLE_ROUND(); \
    CHACHA_DOUBLE_ROUND(); \
    CHACHA_DOUBLE_ROUND(); \
    CHACHA_DOUBLE_ROUND(); \
    CHACHA_DOUBLE_ROUND(); \
    CHACHA_DOUBLE_ROUND(); \
    CHACHA_DOUBLE_ROUND(); \
} while (0)

static inline void chacha20_2block_scalar_ilp(
    uint8_t * restrict out,
    const uint8_t * restrict in,

    const uint32_t c0,
    const uint32_t c1,
    const uint32_t c2,
    const uint32_t c3,
    const uint32_t c4,
    const uint32_t c5,
    const uint32_t c6,
    const uint32_t c7,
    const uint32_t c8,
    const uint32_t c9,
    const uint32_t c10,
    const uint32_t c11,
    const uint32_t c12,
    const uint32_t c13,
    const uint32_t c14,
    const uint32_t c15
) {
    uint32_t a0  = c0;   uint32_t b0  = c0;
    uint32_t a1  = c1;   uint32_t b1  = c1;
    uint32_t a2  = c2;   uint32_t b2  = c2;
    uint32_t a3  = c3;   uint32_t b3  = c3;
    uint32_t a4  = c4;   uint32_t b4  = c4;
    uint32_t a5  = c5;   uint32_t b5  = c5;
    uint32_t a6  = c6;   uint32_t b6  = c6;
    uint32_t a7  = c7;   uint32_t b7  = c7;
    uint32_t a8  = c8;   uint32_t b8  = c8;
    uint32_t a9  = c9;   uint32_t b9  = c9;
    uint32_t a10 = c10;  uint32_t b10 = c10;
    uint32_t a11 = c11;  uint32_t b11 = c11;
    uint32_t a12 = c12;  uint32_t b12 = c12 + 1;
    uint32_t a13 = c13;  uint32_t b13 = c13;
    uint32_t a14 = c14;  uint32_t b14 = c14;
    uint32_t a15 = c15;  uint32_t b15 = c15;

    CHACHA20_ROUNDS_2BLOCK();

    store32_le(out +   0, (a0  + c0)       ^ load32_le(in +   0));
    store32_le(out +   4, (a1  + c1)       ^ load32_le(in +   4));
    store32_le(out +   8, (a2  + c2)       ^ load32_le(in +   8));
    store32_le(out +  12, (a3  + c3)       ^ load32_le(in +  12));
    store32_le(out +  16, (a4  + c4)       ^ load32_le(in +  16));
    store32_le(out +  20, (a5  + c5)       ^ load32_le(in +  20));
    store32_le(out +  24, (a6  + c6)       ^ load32_le(in +  24));
    store32_le(out +  28, (a7  + c7)       ^ load32_le(in +  28));
    store32_le(out +  32, (a8  + c8)       ^ load32_le(in +  32));
    store32_le(out +  36, (a9  + c9)       ^ load32_le(in +  36));
    store32_le(out +  40, (a10 + c10)      ^ load32_le(in +  40));
    store32_le(out +  44, (a11 + c11)      ^ load32_le(in +  44));
    store32_le(out +  48, (a12 + c12)      ^ load32_le(in +  48));
    store32_le(out +  52, (a13 + c13)      ^ load32_le(in +  52));
    store32_le(out +  56, (a14 + c14)      ^ load32_le(in +  56));
    store32_le(out +  60, (a15 + c15)      ^ load32_le(in +  60));

    store32_le(out +  64, (b0  + c0)       ^ load32_le(in +  64));
    store32_le(out +  68, (b1  + c1)       ^ load32_le(in +  68));
    store32_le(out +  72, (b2  + c2)       ^ load32_le(in +  72));
    store32_le(out +  76, (b3  + c3)       ^ load32_le(in +  76));
    store32_le(out +  80, (b4  + c4)       ^ load32_le(in +  80));
    store32_le(out +  84, (b5  + c5)       ^ load32_le(in +  84));
    store32_le(out +  88, (b6  + c6)       ^ load32_le(in +  88));
    store32_le(out +  92, (b7  + c7)       ^ load32_le(in +  92));
    store32_le(out +  96, (b8  + c8)       ^ load32_le(in +  96));
    store32_le(out + 100, (b9  + c9)       ^ load32_le(in + 100));
    store32_le(out + 104, (b10 + c10)      ^ load32_le(in + 104));
    store32_le(out + 108, (b11 + c11)      ^ load32_le(in + 108));
    store32_le(out + 112, (b12 + c12 + 1)  ^ load32_le(in + 112));
    store32_le(out + 116, (b13 + c13)      ^ load32_le(in + 116));
    store32_le(out + 120, (b14 + c14)      ^ load32_le(in + 120));
    store32_le(out + 124, (b15 + c15)      ^ load32_le(in + 124));
}

static inline void chacha20_block_scalar_fast(
    uint8_t * restrict out,
    const uint8_t * restrict in,

    const uint32_t c0,
    const uint32_t c1,
    const uint32_t c2,
    const uint32_t c3,
    const uint32_t c4,
    const uint32_t c5,
    const uint32_t c6,
    const uint32_t c7,
    const uint32_t c8,
    const uint32_t c9,
    const uint32_t c10,
    const uint32_t c11,
    const uint32_t c12,
    const uint32_t c13,
    const uint32_t c14,
    const uint32_t c15
) {
    uint32_t x0  = c0;
    uint32_t x1  = c1;
    uint32_t x2  = c2;
    uint32_t x3  = c3;
    uint32_t x4  = c4;
    uint32_t x5  = c5;
    uint32_t x6  = c6;
    uint32_t x7  = c7;
    uint32_t x8  = c8;
    uint32_t x9  = c9;
    uint32_t x10 = c10;
    uint32_t x11 = c11;
    uint32_t x12 = c12;
    uint32_t x13 = c13;
    uint32_t x14 = c14;
    uint32_t x15 = c15;

    CHACHA20_ROUNDS_SCALAR();

    store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
    store32_le(out +  4, (x1  + c1)  ^ load32_le(in +  4));
    store32_le(out +  8, (x2  + c2)  ^ load32_le(in +  8));
    store32_le(out + 12, (x3  + c3)  ^ load32_le(in + 12));

    store32_le(out + 16, (x4  + c4)  ^ load32_le(in + 16));
    store32_le(out + 20, (x5  + c5)  ^ load32_le(in + 20));
    store32_le(out + 24, (x6  + c6)  ^ load32_le(in + 24));
    store32_le(out + 28, (x7  + c7)  ^ load32_le(in + 28));

    store32_le(out + 32, (x8  + c8)  ^ load32_le(in + 32));
    store32_le(out + 36, (x9  + c9)  ^ load32_le(in + 36));
    store32_le(out + 40, (x10 + c10) ^ load32_le(in + 40));
    store32_le(out + 44, (x11 + c11) ^ load32_le(in + 44));

    store32_le(out + 48, (x12 + c12) ^ load32_le(in + 48));
    store32_le(out + 52, (x13 + c13) ^ load32_le(in + 52));
    store32_le(out + 56, (x14 + c14) ^ load32_le(in + 56));
    store32_le(out + 60, (x15 + c15) ^ load32_le(in + 60));
}

static inline void chacha20_keystream_block_scalar(
    uint8_t * restrict out,

    const uint32_t c0,
    const uint32_t c1,
    const uint32_t c2,
    const uint32_t c3,
    const uint32_t c4,
    const uint32_t c5,
    const uint32_t c6,
    const uint32_t c7,
    const uint32_t c8,
    const uint32_t c9,
    const uint32_t c10,
    const uint32_t c11,
    const uint32_t c12,
    const uint32_t c13,
    const uint32_t c14,
    const uint32_t c15
) {
    uint32_t x0  = c0;
    uint32_t x1  = c1;
    uint32_t x2  = c2;
    uint32_t x3  = c3;
    uint32_t x4  = c4;
    uint32_t x5  = c5;
    uint32_t x6  = c6;
    uint32_t x7  = c7;
    uint32_t x8  = c8;
    uint32_t x9  = c9;
    uint32_t x10 = c10;
    uint32_t x11 = c11;
    uint32_t x12 = c12;
    uint32_t x13 = c13;
    uint32_t x14 = c14;
    uint32_t x15 = c15;

    CHACHA20_ROUNDS_SCALAR();

    store32_le(out +  0, x0  + c0);
    store32_le(out +  4, x1  + c1);
    store32_le(out +  8, x2  + c2);
    store32_le(out + 12, x3  + c3);

    store32_le(out + 16, x4  + c4);
    store32_le(out + 20, x5  + c5);
    store32_le(out + 24, x6  + c6);
    store32_le(out + 28, x7  + c7);

    store32_le(out + 32, x8  + c8);
    store32_le(out + 36, x9  + c9);
    store32_le(out + 40, x10 + c10);
    store32_le(out + 44, x11 + c11);

    store32_le(out + 48, x12 + c12);
    store32_le(out + 52, x13 + c13);
    store32_le(out + 56, x14 + c14);
    store32_le(out + 60, x15 + c15);
}

FORCE_INLINE void poly1305_process_block_128(unsigned __int128 n, unsigned __int128 *acc0, unsigned __int128 *acc1, const unsigned __int128 pr0,  const unsigned __int128 pr1, const unsigned __int128 mask65, const unsigned __int128 pow63) {
    *acc0 += n & mask65;
    *acc1 += (n >> 65) + pow63;

    *acc1 += *acc0 >> 65;
    *acc0 &= mask65;

    unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
    unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;

    p1 += p0 >> 65;
    p0 &= mask65;

    p0 += (p1 >> 65) * 5;
    p1 &= mask65;

    *acc1 = p1 + (p0 >> 65);
    *acc0 = p0 & mask65;
}

static inline void poly1305_process_bytes(const uint8_t *data, uint64_t len, unsigned __int128 *acc0, unsigned __int128 *acc1, const unsigned __int128 pr0, const unsigned __int128 pr1,     const unsigned __int128 mask65, const unsigned __int128 pow63) {
    uint64_t i = 0;

    for (; i + 16 <= len; i += 16) {
        unsigned __int128 n;
        memcpy(&n, data + i, 16);

        poly1305_process_block_128(n, acc0, acc1, pr0, pr1, mask65, pow63);
    }

    if (i < len) {
        uint8_t block[16] = {0};
        unsigned __int128 n;

        memcpy(block, data + i, len - i);
        memcpy(&n, block, 16);

        poly1305_process_block_128(n, acc0, acc1, pr0, pr1,  mask65, pow63);
    }
}

void chacha20_poly1305_aead_ctx_opt(const uint8_t * restrict plaintext, const chacha20_key_ctx * restrict ctx, const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t * restrict out){
    const uint32_t c0  = ctx->c0;
    const uint32_t c1  = ctx->c1;
    const uint32_t c2  = ctx->c2;
    const uint32_t c3  = ctx->c3;
    const uint32_t c4  = ctx->c4;
    const uint32_t c5  = ctx->c5;
    const uint32_t c6  = ctx->c6;
    const uint32_t c7  = ctx->c7;
    const uint32_t c8  = ctx->c8;
    const uint32_t c9  = ctx->c9;
    const uint32_t c10 = ctx->c10;
    const uint32_t c11 = ctx->c11;

    uint32_t c12 = 1;

    uint32_t c13 = load32_le(nonce + 0);
    uint32_t c14 = load32_le(nonce + 4);
    uint32_t c15 = load32_le(nonce + 8);

    uint64_t offset = 0;
    const uint64_t full_1block_size = ptxt_size & ~UINT64_C(63);

    for (; offset < full_1block_size; offset += 64) {
        chacha20_block_scalar_fast(
            out + offset,
            plaintext + offset,
            c0, c1, c2, c3,
            c4, c5, c6, c7,
            c8, c9, c10, c11,
            c12,
            c13, c14, c15
        );

        c12++;
    }

    // Partial block
    if (offset < ptxt_size) {
        const uint64_t rem = ptxt_size - offset;
        uint8_t stream[64];

        chacha20_keystream_block_scalar(
            stream,
            c0, c1, c2, c3,
            c4, c5, c6, c7,
            c8, c9, c10, c11,
            c12,
            c13, c14, c15
        );

        for (uint64_t i = 0; i < rem; ++i) {
            out[offset + i] = plaintext[offset + i] ^ stream[i];
        }
    }
    
    // POLY1305 MAC Generation

    // Key Generation for Poly1305
    // ChaCha20-Poly1305 uses counter = 0 for the Poly1305 one-time key.
    uint8_t poly_key_block[64];

    chacha20_keystream_block_scalar(
        poly_key_block,
        c0, c1, c2, c3,
        c4, c5, c6, c7,
        c8, c9, c10, c11,
        0,              // counter = 0 for Poly1305 key
        c13, c14, c15
    );

    // First 32 bytes are the Poly1305 key.
    const uint8_t *poly1305_key = poly_key_block;

    unsigned __int128 r, s;

    memcpy(&r, poly1305_key, 16);
    r &= ((unsigned __int128)0x0ffffffc0ffffffc << 64) | 0x0ffffffc0fffffff;

    memcpy(&s, poly1305_key + 16, 16);

    const unsigned __int128 mask65 = ((((unsigned __int128)1) << 65) - 1);
    const unsigned __int128 pow63 = ((unsigned __int128)1 << 63);

    const unsigned __int128 pr0 = r & mask65;
    const unsigned __int128 pr1 = r >> 65;

    unsigned __int128 acc0 = 0;
    unsigned __int128 acc1 = 0;



    /* AAD */
    if (aad_len > 0) {
        poly1305_process_bytes(aad, aad_len, &acc0, &acc1, pr0, pr1, mask65, pow63);
    }

    /* Ciphertext */
    if (ptxt_size > 0) {
        poly1305_process_bytes(out, ptxt_size, &acc0, &acc1, pr0, pr1, mask65, pow63);
    }

    /* Length block: aad_len || ciphertext_len */
    uint8_t len_block[16];

    store64_le(len_block + 0, aad_len);
    store64_le(len_block + 8, ptxt_size);

    unsigned __int128 n;
    memcpy(&n, len_block, 16);

    poly1305_process_block_128(n, &acc0, &acc1, pr0, pr1, mask65, pow63);
    

    unsigned __int128 h_lo = acc0 | (acc1 << 65);
    unsigned __int128 t = h_lo + 5;

    if ((acc1 >> 63) == 3 && t < h_lo) {
        h_lo = t;
    }

    h_lo += s;

    memcpy(out + ptxt_size, &h_lo, 16);

}
