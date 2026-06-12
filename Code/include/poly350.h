#pragma once

#include <stdint.h>
#include <stddef.h>
#include <stdlib.h>
#include <string.h>

typedef struct {    
    unsigned __int128 r;
    unsigned __int128 s;

    unsigned __int128 accumulator[7]; // 7 limbs of 50 bits each to hold the 350-bit accumulator value
} Poly350Baseline;

void poly350_baseline_init(Poly350Baseline* ctx, const uint8_t *key);

void poly350_baseline_update(Poly350Baseline* ctx, const uint8_t *m, size_t m_len);

void poly350_baseline_finalize(Poly350Baseline* ctx, uint8_t out[16]);

void poly350_baseline(const uint8_t *plaintext, const uint8_t key[32], size_t ptxt_size, uint8_t out[16]);