#include "chacha_poly1305.h"

static uint64_t ceil_div_u64(uint64_t x, uint64_t y) {
    return (x + y - 1u) / y;
}

uint64_t chacha_poly1305_aead_baseline_iops(
    size_t ptxt_size,
    size_t aad_len,
    int include_final_reduction
) {
    const uint64_t p = (uint64_t)ptxt_size;
    const uint64_t a = (uint64_t)aad_len;

    const uint64_t chacha_blocks = ceil_div_u64(p, 64u);
    const uint64_t poly_blocks =
        1u + ceil_div_u64(a, 16u) + ceil_div_u64(p, 16u);

    /*
       Fixed work outside the variable-size ChaCha encryption loop
       and outside the Poly1305 block loop.

       Breakdown:
       2    mask65
       72   ctx_key key load
       27   ctx_key nonce load
       16   block0 state copy
       1610 block0 ChaCha rounds
       32   block0 add original state
       128  block0 serialization
       72   cipher key load
       27   cipher nonce load
       8    padded lengths / mac_data_len arithmetic
       1    mac_data copy accounting, as in your comments
       2    len_ptr arithmetic
       32   aad_len serialization
       32   ptxt_size serialization
       28   r_lo/r_hi load-combine
       5    poly_r construction/clamp
       28   s_lo/s_hi load-combine
       2    poly_s construction
       3    h_lo/h_hi split
       2    t/tc computation
       2    h_lo += poly_s and tag_hi shift
       30   tag serialization

       Total = 2161
    */
    const uint64_t fixed_work = 2161u;

    /*
       Encryption loop:

       Per 64-byte ChaCha block:
       16 + 1610 + 32 + 128 + 1 + 2 = 1789

       XOR loop over all blocks:
       2 * ptxt_size
    */
    const uint64_t chacha_work =
        chacha_blocks * 1789u + 2u * p;

    /*
       Poly1305 block loop:

       Per 16-byte mac_data block:
       28 + 13 + 5 + 12 + 2 = 60

       Number of blocks:
       1 + ceil(aad_len / 16) + ceil(ptxt_size / 16)
    */
    const uint64_t poly1305_work =
        poly_blocks * 60u;

    /*
       The partial-block branch is never taken here because:

       mac_data_len = 16 * poly_blocks

       so poly_len starts as a multiple of 16 and ends as 0.
    */
    const uint64_t partial_block_work = 0u;

    /*
       Final conditional reduction:

       +3 only if H >= 2^130 - 5,
       where H = h_lo + 2^128 * h_hi before the final reduction.
    */
    const uint64_t final_reduction_work =
        include_final_reduction ? 3u : 0u;

    return fixed_work
         + chacha_work
         + poly1305_work
         + partial_block_work
         + final_reduction_work;
}