#include "chacha20.h"

const uint32_t CHACHA20_CONSTANTS[4] = { 0x61707865, 0x3320646e, 0x79622d32, 0x6b206574 };

uint32_t rotate_left(uint32_t x, int n) {
    return (x << n) | (x >> (32 - n));
}

void quarter_round(uint32_t *a, uint32_t *b, uint32_t *c, uint32_t *d) {
    *a += *b; *d ^= *a; *d = rotate_left(*d, 16);
    *c += *d; *b ^= *c; *b = rotate_left(*b, 12);
    *a += *b; *d ^= *a; *d = rotate_left(*d, 8);
    *c += *d; *b ^= *c; *b = rotate_left(*b, 7);
}

void chacha20_block(ChaCha20Baseline* ctx, uint8_t output[64]) {
    uint32_t working_state[16];
    for (int i = 0; i < 16; ++i) {
        working_state[i] = ctx->state[i];
    }

    for (int i = 0; i < 10; ++i) {
        quarter_round(&working_state[0], &working_state[4], &working_state[8],  &working_state[12]);
        quarter_round(&working_state[1], &working_state[5], &working_state[9],  &working_state[13]);
        quarter_round(&working_state[2], &working_state[6], &working_state[10], &working_state[14]);
        quarter_round(&working_state[3], &working_state[7], &working_state[11], &working_state[15]);
        quarter_round(&working_state[0], &working_state[5], &working_state[10], &working_state[15]);
        quarter_round(&working_state[1], &working_state[6], &working_state[11], &working_state[12]);
        quarter_round(&working_state[2], &working_state[7], &working_state[8],  &working_state[13]);
        quarter_round(&working_state[3], &working_state[4], &working_state[9],  &working_state[14]);
    }

    for (int i = 0; i < 16; ++i) {
        working_state[i] += ctx->state[i];
    }

    memcpy(output, working_state, 64);
}

void chacha20_baseline_init(ChaCha20Baseline* ctx, const uint8_t key[32], const uint8_t nonce[12], uint32_t counter) {
    memcpy(&ctx->state[0], CHACHA20_CONSTANTS, 16);
    memcpy(&ctx->state[4], key, 32);
    ctx->state[12] = counter;
    memcpy(&ctx->state[13], nonce, 12);
}

void chacha20_baseline_encrypt(ChaCha20Baseline* ctx, uint8_t* data, size_t length) {
    uint8_t keystream[64];
    while (length > 0) {
        chacha20_block(ctx, keystream);
        size_t size = length < 64 ? length : 64;
        for (size_t i = 0; i < size; i++) {
            data[i] ^= keystream[i];
        }
        data += size;
        length -= size;
        ctx->state[12]++;
    }
}

void chacha20_baseline(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], size_t ptxt_size, uint8_t *out) {
    uint32_t counter = 1;

    ChaCha20Baseline cipher;
    chacha20_baseline_init(&cipher, key, nonce, counter);
    memcpy(out, plaintext, ptxt_size);
    chacha20_baseline_encrypt(&cipher, out, ptxt_size);
}