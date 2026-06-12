#pragma once

#include <stdint.h>
#include <stddef.h>
#include <string.h>

typedef struct {
    uint32_t state[16];
} ChaCha20Baseline;

void chacha20_block(ChaCha20Baseline* ctx, uint8_t output[64]);

void chacha20_baseline_init(ChaCha20Baseline* ctx, const uint8_t key[32], const uint8_t nonce[12], uint32_t counter);

void chacha20_baseline_encrypt(ChaCha20Baseline* ctx, uint8_t* data, size_t length);

void chacha20_baseline(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], size_t ptxt_size, uint8_t *out);

void chacha20_intrinsics(const uint8_t * restrict plaintext, const uint8_t key[32], const uint8_t nonce[12], size_t ptxt_size, uint8_t * restrict out);

void chacha20_aligned(const uint8_t * restrict plaintext, const uint8_t key[32], const uint8_t nonce[12], size_t ptxt_size, uint8_t * restrict out);

void chacha20_aligned8(const uint8_t * restrict plaintext, const uint8_t key[32], const uint8_t nonce[12], size_t ptxt_size, uint8_t * restrict out);
