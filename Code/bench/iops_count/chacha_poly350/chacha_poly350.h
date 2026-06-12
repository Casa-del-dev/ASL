#ifndef IOPS_COUNT_CHACHA_POLY350_H
#define IOPS_COUNT_CHACHA_POLY350_H

#include <stddef.h>
#include <stdint.h>

uint64_t chacha_poly350_aead_baseline_iops(
    size_t plaintext_size,
    size_t aad_len,
    int include_ab_ge_mod_correction
);

uint64_t chacha_poly350_aead_inlined_iops(
    size_t plaintext_size,
    size_t aad_len,
    int include_ab_ge_mod_correction
);

uint64_t chacha_poly350_aead_cache_iops(size_t ptxt_size);

uint64_t chacha_poly350_aead_scalaropt_iops(size_t ptxt_size);

uint64_t chacha_poly350_aead_vector_iops(size_t ptxt_size);

#endif