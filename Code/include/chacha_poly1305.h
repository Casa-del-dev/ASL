#ifndef CHACHA_POLY1305_H
#define CHACHA_POLY1305_H

#include <stdint.h>
#include <stddef.h>
#include <stdio.h>
#include "chacha20.h"
#include "poly1305.h"

// Optimization used for and after ILP.c
typedef struct {
    uint32_t c0;
    uint32_t c1;
    uint32_t c2;
    uint32_t c3;
    uint32_t c4;
    uint32_t c5;
    uint32_t c6;
    uint32_t c7;
    uint32_t c8;
    uint32_t c9;
    uint32_t c10;
    uint32_t c11;
} chacha20_key_ctx;

void chacha20_key_ctx_init(
    chacha20_key_ctx *ctx,
    const uint8_t key[32]
);

void chacha20_poly1305_aead_baseline(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, size_t aad_len, size_t ptxt_size, uint8_t *out);

void chacha20_poly1305_aead_inlined(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, size_t aad_len, size_t ptxt_size, uint8_t *out);

void chacha20_poly1305_aead_basic_opt(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out);

void chacha20_poly1305_aead_aliasing(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out);

void chacha20_poly1305_aead_adv_opt(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out);

void chacha20_poly1305_aead_ctx_opt(const uint8_t * restrict plaintext, const chacha20_key_ctx * restrict ctx, const uint8_t nonce[12], const uint8_t *aad, uint64_t aad_len, uint64_t ptxt_size, uint8_t * restrict out);

void chacha20_poly1305_aead_mixed(const uint8_t * restrict plaintext, const chacha20_key_ctx * restrict ctx, const uint8_t nonce[12], const uint8_t *aad, uint64_t aad_len, uint64_t ptxt_size, uint8_t * restrict out);

void chacha20_poly1305_aead_chunked(const uint8_t * restrict plaintext, const chacha20_key_ctx * restrict ctx, const uint8_t nonce[12], const uint8_t *aad, uint64_t aad_len, uint64_t ptxt_size, uint8_t * restrict out);

void chacha20_poly1305_aead_opt_intrinsics(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out);

void chacha20_poly1305_aead_AVX512(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out);

void chacha20_poly1305_aead_intrinsics(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out);

void chacha20_poly1305_aead_4blocks(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out);

void chacha20_poly1305_aead_openssl(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out);

void chacha20_poly1305_aead_best(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out);

void print128(__int128 num);

#endif // CHACHA_POLY1305_H