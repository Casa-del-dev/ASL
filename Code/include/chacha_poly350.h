#pragma once

#include <stdint.h>
#include <stddef.h>
#include <stdio.h>
#include "chacha20.h"
#include "poly350.h"

void chacha20_poly350_aead_baseline(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out);

void chacha20_poly350_aead_inlined(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out);

void chacha20_poly350_aead_cache(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out);

void chacha20_poly350_aead_precompute(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out);

void chacha20_poly350_aead_aliasing(const uint8_t *restrict plaintext, const uint8_t *restrict key, const uint8_t *restrict nonce, const uint8_t *restrict aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *restrict out);

void chacha20_poly350_aead_unroll(const uint8_t *restrict plaintext, const uint8_t *restrict key, const uint8_t *restrict nonce, const uint8_t *restrict aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *restrict out);

void chacha20_poly350_aead_intrinsics(const uint8_t *restrict plaintext, const uint8_t *restrict key, const uint8_t *restrict nonce, const uint8_t *restrict aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *restrict out);

void chacha20_poly350_aead_ilp(const uint8_t *restrict plaintext, const uint8_t *restrict key, const uint8_t *restrict nonce, const uint8_t *restrict aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *restrict out);

void chacha20_poly350_aead_AVX512(const uint8_t *restrict plaintext, const uint8_t *restrict key, const uint8_t *restrict nonce, const uint8_t *restrict aad, size_t aad_len, size_t ptxt_size, uint8_t *restrict out);