#include "chacha_poly350.h"

static uint64_t ceil_div_u64(uint64_t x, uint64_t y) {
    return (x + y - 1u) / y;
}

uint64_t chacha_poly350_aead_baseline_iops(
    size_t plaintext_size,
    size_t aad_len,
    int include_ab_ge_mod_correction
) {
    const uint64_t p = (uint64_t)plaintext_size;
    const uint64_t a = (uint64_t)aad_len;

    const uint64_t p_blocks_64 = ceil_div_u64(p, 64u);
    const uint64_t B = 1u + ceil_div_u64(a, 16u) + ceil_div_u64(p, 16u);

    const uint64_t fixed_work = 2227u;
    const uint64_t chacha_work = p_blocks_64 * 1789u + 2u * p;
    const uint64_t poly350_work = B * 186u;

    /*
       This is always zero because 16 * B is always divisible by 16.
       Else 175u
    */
    const uint64_t padding_work = 0u;

    /*
       Exact correction from actual Poly350 final reduction.
    */
    const uint64_t final_reduction_work =
        include_ab_ge_mod_correction ? 3u : 0u;

    return fixed_work
         + chacha_work
         + poly350_work
         + padding_work
         + final_reduction_work;
}