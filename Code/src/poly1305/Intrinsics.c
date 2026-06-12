#include "poly1305.h"

extern int final_reduction_taken; // used for benching!!

// Mask to extract exactly 65 bits
#define MASK65 ((((unsigned __int128)1) << 65) - 1)

static unsigned __int128 load128_littleEndian(const uint8_t *p) {
    uint64_t lo = (uint64_t)p[0] | ((uint64_t)p[1] << 8) | ((uint64_t)p[2] << 16) | ((uint64_t)p[3] << 24) | ((uint64_t)p[4] << 32) | ((uint64_t)p[5] << 40) | ((uint64_t)p[6] << 48) | ((uint64_t)p[7] << 56);
    uint64_t hi = (uint64_t)p[8] | ((uint64_t)p[9] << 8) | ((uint64_t)p[10] << 16) | ((uint64_t)p[11] << 24) | ((uint64_t)p[12] << 32) | ((uint64_t)p[13] << 40) | ((uint64_t)p[14] << 48) | ((uint64_t)p[15] << 56);
    return ((unsigned __int128)hi << 64) | lo;
}

static void store128_littleEndian(uint8_t *p, unsigned __int128 x) {
    uint64_t lo = (uint64_t)x;
    uint64_t hi = (uint64_t)(x >> 64);

    p[0] = lo & 0xFF;
    p[1] = (lo >> 8) & 0xFF;
    p[2] = (lo >> 16) & 0xFF;
    p[3] = (lo >> 24) & 0xFF;
    p[4] = (lo >> 32) & 0xFF;
    p[5] = (lo >> 40) & 0xFF;
    p[6] = (lo >> 48) & 0xFF;
    p[7] = (lo >> 56) & 0xFF;
    p[8] = hi & 0xFF;
    p[9] = (hi >> 8) & 0xFF;
    p[10] = (hi >> 16) & 0xFF;
    p[11] = (hi >> 24) & 0xFF;
    p[12] = (hi >> 32) & 0xFF;
    p[13] = (hi >> 40) & 0xFF;
    p[14] = (hi >> 48) & 0xFF;
    p[15] = (hi >> 56) & 0xFF;
}

static void poly1305_intrinsics_block(Poly1305Baseline* ctx, const uint8_t *m, uint32_t hibit) {
    unsigned __int128 n = load128_littleEndian(m);

    // Split the incoming block into 65-bit pieces. 
    unsigned __int128 m0 = n & MASK65;
    unsigned __int128 m1 = (n >> 65);

    // m || hibit = n + hibit*2^128 = m1 + hibit*2^63
    m1 += ((unsigned __int128)hibit << 63);
    
    // accumulator += n 
    ctx->accumulator[0] += m0;
    ctx->accumulator[1] += m1;

    // Reduce if necessary to keep the accumulators strictly within 65 bits before multiplication
    ctx->accumulator[1] += ctx->accumulator[0] >> 65;
    ctx->accumulator[0] &= MASK65;

    // accumulator = (r * accumulator) mod (2^130 - 5)
    // r = r0 + r1*2^65
    unsigned __int128 r0 = ctx->r & MASK65;
    unsigned __int128 r1 = ctx->r >> 65;

    // r*accumulator = (r0 + r1*2^65) * (accumulator[0] + accumulator[1]*2^65)
    // r*accumulator = r0*accumulator[0] + r0*accumulator[1]*2^65 + r1*accumulator[0]*2^65 + r1*accumulator[1]*2^130
    unsigned __int128 p0 = ctx->accumulator[0] * r0;
    unsigned __int128 p1 = ctx->accumulator[0] * r1 + ctx->accumulator[1] * r0;
    unsigned __int128 p2 = ctx->accumulator[1] * r1;
    
    // r*accumulator = p0 + p1*2^65 + p2*2^130
    // 2^130 - 5 = 0 mod p => 2^130 = 5 mod p 
    // r*accumulator = p0 + p1*2^65 + p2*5
    p0 += p2 * 5;

    // Extract the carry from p0 and add it to p1
    p1 += p0 >> 65;
    p0 &= MASK65;

    // r*accumulator = p0 + p1*2^65 = p0 + (p1 & MASK65)*2^65 + (p1 >> 65)*2^130
    // r*accumulator = p0 + (p1 & MASK65)*2^65 + (p1 >> 65)*5
    p0 += (p1 >> 65) * 5;
    p1 &= MASK65;

    // Extracting the carry from p0 again in case the addition of c1*5 caused an overflow
    ctx->accumulator[1] = p1 + (p0 >> 65);
    ctx->accumulator[0] = p0 & MASK65;
}

void poly1305_intrinsics_init(Poly1305Baseline* ctx, const uint8_t *key) {
    ctx->r = load128_littleEndian(key);
    ctx->r &= ((unsigned __int128)0x0ffffffc0ffffffc << 64) | 0x0ffffffc0fffffff;
    ctx->s = load128_littleEndian(key + 16);

    ctx->accumulator[0] = 0;
    ctx->accumulator[1] = 0;
}

void poly1305_intrinsics_update(Poly1305Baseline* ctx, const uint8_t* data, size_t length) {
    // Process 16-byte blocks
    while (length >= 16) {
        poly1305_intrinsics_block(ctx, data, 1);
        data += 16;
        length -= 16;
    }

    // Process the final partial block
    if (length > 0) {
        uint8_t block[16] = {0};            // Zero-pad the final block
        memcpy(block, data, length);
        block[length] = 1;                  // m || 0x01
        poly1305_intrinsics_block(ctx, block, 0);
    }
}

void poly1305_intrinsics_finalize(Poly1305Baseline* ctx, uint8_t tag[16]) {
    unsigned __int128 h0 = ctx->accumulator[0];
    unsigned __int128 h1 = ctx->accumulator[1];

    // Pack into 128-bit (LOWER) + 2-BIT (UPPER)
    unsigned __int128 h_lo = h0 | (h1 << 65);
    unsigned __int128 h_hi = h1 >> 63;

    // Final reduction: if accumulator >= 2^130 - 5, add -(2^130 - 5) 
    unsigned __int128 t = h_lo + 5;
    uint32_t tc = h_hi + (t < h_lo ? 1 : 0);
    
    if (tc >> 2) {                          // If h_lo + h_hi*2^128 >= 2^130 - 5, then tc will have its 2nd bit set
        final_reduction_taken = 1;          // used for benching!!
        h_lo = t;                           // accumulator += 5
        h_hi = tc & 3;                      // accumulator -= 2^130
    }

    // accumulator += s
    h_lo += ctx->s;

    // Extract the least significant 128 bits of the accumulator as the tag 
    store128_littleEndian(tag, h_lo);
}

void poly1305_intrinsics(const uint8_t *plaintext, const uint8_t key[32], size_t ptxt_size, uint8_t out[16]) {
    Poly1305Baseline poly;

    poly1305_intrinsics_init(&poly, key);
    poly1305_intrinsics_update(&poly, plaintext, ptxt_size);
    poly1305_intrinsics_finalize(&poly, out);
}
