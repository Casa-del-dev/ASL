#ifndef IOPS_COUNT_CHACHA_POLY1305_H
#define IOPS_COUNT_CHACHA_POLY1305_H

#include <stddef.h>
#include <stdint.h>

uint64_t chacha_poly1305_aead_baseline_iops(
    size_t plaintext_size,
    size_t aad_len,
    int include_ab_ge_mod_correction
);

uint64_t chacha_poly1305_aead_inlined_iops(
    size_t plaintext_size,
    size_t aad_len,
    int include_ab_ge_mod_correction
);

uint64_t chacha_poly1305_aead_opt_intrinsics_iops(
    size_t plaintext_size,
    size_t aad_len
);

uint64_t chacha_poly1305_aead_vector_iops(size_t ptxt_size);

uint64_t chacha_poly1305_aead_aliasing_iops(size_t ptxt_size);

uint64_t chacha_poly1305_aead_advopt_iops(size_t ptxt_size);

#endif