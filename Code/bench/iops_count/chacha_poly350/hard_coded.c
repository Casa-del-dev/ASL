// First, get a couple of measurements using ../../gdb_count_instructions.py
// Then, do a linear regression with https://www.desmos.com/calculator/pkxnkzztei
// Finally, create a function with the m and b values

#include <stddef.h>
#include <stdint.h>
#include "chacha_poly350.h"

uint64_t chacha_poly350_aead_cache_iops(size_t ptxt_size) {
    return (uint64_t)(30.54688*ptxt_size +632);
}

// works for precompute, aliasing, unroll
uint64_t chacha_poly350_aead_scalaropt_iops(size_t ptxt_size) {
    return (uint64_t)(30.5625*ptxt_size + 632);
}

// works for intrinsics, ILP and AVX512
uint64_t chacha_poly350_aead_vector_iops(size_t ptxt_size) {
    return (uint64_t)(34.49219*ptxt_size + 626);
}