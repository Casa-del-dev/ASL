#pragma once

#include <stdint.h>
#include <stddef.h>
#include <stdlib.h>
#include <string.h>

typedef struct {    
    unsigned __int128 r;
    unsigned __int128 s;

    unsigned __int128 accumulator[2]; // 2 limbs of 65 bits each to hold the 130-bit accumulator value
} Poly1305Baseline;

void poly1305_baseline_init(Poly1305Baseline* ctx, const uint8_t *key);

void poly1305_baseline_update(Poly1305Baseline* ctx, const uint8_t *m, size_t m_len);

void poly1305_baseline_finalize(Poly1305Baseline* ctx, uint8_t out[16]);

void poly1305_baseline(const uint8_t *plaintext, const uint8_t key[32], size_t ptxt_size, uint8_t out[16]);

void poly1305_intrinsics_init(Poly1305Baseline* ctx, const uint8_t *key);

void poly1305_intrinsics_update(Poly1305Baseline* ctx, const uint8_t *m, size_t m_len);

void poly1305_intrinsics_finalize(Poly1305Baseline* ctx, uint8_t out[16]);

void poly1305_intrinsics(const uint8_t *plaintext, const uint8_t key[32], size_t ptxt_size, uint8_t out[16]);
