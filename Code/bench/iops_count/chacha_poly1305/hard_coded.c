// First, get a couple of measurements using ../../gdb_count_instructions.py
// Then, do a linear regression with https://www.desmos.com/calculator/pkxnkzztei
// Finally, create a function with the m and b values

#include <stddef.h>
#include <stdint.h>
#include "chacha_poly1305.h"

// This works for opt_intrinsics, AVX512
uint64_t chacha_poly1305_aead_vector_iops(size_t ptxt_size) {
    return (uint64_t)(27.84766*ptxt_size + 2003);
}

uint64_t chacha_poly1305_aead_aliasing_iops(size_t ptxt_size) {
    return (uint64_t)(3.6875*ptxt_size + 1105);
}

uint64_t chacha_poly1305_aead_advopt_iops(size_t ptxt_size) {
    return (uint64_t)(18.5*ptxt_size + 185);
}