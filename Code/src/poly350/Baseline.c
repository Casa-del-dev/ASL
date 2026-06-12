#include "poly350.h"

extern int final_reduction_taken; // used for benching!!

// Mask to extract exactly correct amount of bits
#define MASK6  ((((unsigned __int128)1) << 6) - 1)
#define MASK28 ((((unsigned __int128)1) << 28) - 1)
#define MASK50 ((((unsigned __int128)1) << 50) - 1)
#define MASK94 ((((unsigned __int128)1) << 94) - 1)

void poly350_block(Poly350Baseline* ctx, const uint8_t *m, uint32_t hibit) {
    unsigned __int128 n;
    memcpy(&n, m, sizeof(n));

    // Split the incoming block into 50-bit pieces. 
    unsigned __int128 m0 = n & MASK50;                   
    unsigned __int128 m1 = (n >> 50) & MASK50;           
    unsigned __int128 m2 = (n >> 100);                   

    // m || hibit = n + hibit*2^128 = m2 + hibit*2^28
    m2 += ((unsigned __int128)hibit << 28);
    
    // accumulator += n
    ctx->accumulator[0] += m0;
    ctx->accumulator[1] += m1;
    ctx->accumulator[2] += m2;

    // Reduce if necessary to keep the accumulators strictly within 50 bits before multiplication
    for (int i = 0; i < 6; i++) {
        ctx->accumulator[i + 1] += ctx->accumulator[i] >> 50;
        ctx->accumulator[i] &= MASK50;
    }   

    // accumulator = (r * accumulator) mod (2^350 - 113)
    // r = r0 + r1*2^50 + r2*2^100
    unsigned __int128 r0 = ctx->r & MASK50;
    unsigned __int128 r1 = (ctx->r >> 50) & MASK50;
    unsigned __int128 r2 = (ctx->r >> 100);

    // r*accumulator = (r0 + r1*2^50 + r2*2^100) * (accumulator[0] + accumulator[1]*2^50 + accumulator[2]*2^100)
    // r*accumulator = r0*accumulator[0] + r0*accumulator[1]*2^50 + r0*accumulator[2]*2^100 + r1*accumulator[0]*2^50 + r1*accumulator[1]*2^100 + r1*accumulator[2]*2^150 + r2*accumulator[0]*2^100 + r2*accumulator[1]*2^150 + r2*accumulator[2]*2^200
    unsigned __int128 p0 = ctx->accumulator[0] * r0;
    unsigned __int128 p1 = ctx->accumulator[0] * r1 + ctx->accumulator[1] * r0;
    unsigned __int128 p2 = ctx->accumulator[0] * r2 + ctx->accumulator[1] * r1 + ctx->accumulator[2] * r0;
    unsigned __int128 p3 = ctx->accumulator[1] * r2 + ctx->accumulator[2] * r1 + ctx->accumulator[3] * r0;
    unsigned __int128 p4 = ctx->accumulator[2] * r2 + ctx->accumulator[3] * r1 + ctx->accumulator[4] * r0;
    unsigned __int128 p5 = ctx->accumulator[3] * r2 + ctx->accumulator[4] * r1 + ctx->accumulator[5] * r0;
    unsigned __int128 p6 = ctx->accumulator[4] * r2 + ctx->accumulator[5] * r1 + ctx->accumulator[6] * r0;
    unsigned __int128 p7 = ctx->accumulator[5] * r2 + ctx->accumulator[6] * r1;
    unsigned __int128 p8 = ctx->accumulator[6] * r2;

    // r*accumulator = p0 + p1*2^50 + p2*2^100 + p3*2^150 + p4*2^200 + p5*2^250 + p6*2^300 + p7*2^350 + p8*2^400
    // 2^350 - 113 = 0 mod p => 2^350 = 113 mod p 
    // r*accumulator = p0 + p1*2^50 + p2*2^100 + p3*2^150 + p4*2^200 + p5*2^250 + p6*2^300 + p7*113 + p8*113*2^50
    p0 += p7 * 113;
    p1 += p8 * 113;

    // Carry propagation and reduction to ensure each limb is strictly within 50 bits
    p1 += p0 >> 50; 
    ctx->accumulator[0] = p0 & MASK50;
    p2 += p1 >> 50; 
    ctx->accumulator[1] = p1 & MASK50;
    p3 += p2 >> 50; 
    ctx->accumulator[2] = p2 & MASK50;
    p4 += p3 >> 50; 
    ctx->accumulator[3] = p3 & MASK50;
    p5 += p4 >> 50; 
    ctx->accumulator[4] = p4 & MASK50;
    p6 += p5 >> 50; 
    ctx->accumulator[5] = p5 & MASK50;

    // r*accumulator = p0 + p1*2^50 + p2*2^100 + p3*2^150 + p4*2^200 + p5*2^250 + p6*2^300
    // r*accumulator = p0 + p1*2^50 + p2*2^100 + p3*2^150 + p4*2^200 + p5*2^250 + (p6 & MASK50)*2^300 + (p6 >> 50)*2^350
    // r*accumulator = p0 + p1*2^50 + p2*2^100 + p3*2^150 + p4*2^200 + p5*2^250 + (p6 & MASK50)*2^300 + (p6 >> 50)*113
    ctx->accumulator[0] += (p6 >> 50) * 113;
    ctx->accumulator[6] = p6 & MASK50;

    // Propagate any carries that may have resulted from the final addition of (p6 >> 50)*113
    for (int i = 0; i < 6; i++) {
        ctx->accumulator[i + 1] += ctx->accumulator[i] >> 50;
        ctx->accumulator[i] &= MASK50;
    }
}

void poly350_baseline_init(Poly350Baseline* ctx, const uint8_t *key) {
    memcpy(&ctx->r, key, sizeof(ctx->r));
    ctx->r &= ((unsigned __int128)0x0ffffffc0ffffffc << 64) | 0x0ffffffc0fffffff;
    memcpy(&ctx->s, key + 16, sizeof(ctx->s));

    for (int i = 0; i < 7; i++) {
        ctx->accumulator[i] = 0;
    }
}

void poly350_baseline_update(Poly350Baseline* ctx, const uint8_t* data, size_t length) {
    // Process 16-byte blocks
    while (length >= 16) {
        poly350_block(ctx, data, 1);
        data += 16;
        length -= 16;
    }

    // Process the final partial block
    if (length > 0) {
        uint8_t block[16] = {0};            // Zero-pad the final block
        memcpy(block, data, length);
        block[length] = 1;                  // m || 0x01
        poly350_block(ctx, block, 0);
    }
}

void poly350_baseline_finalize(Poly350Baseline* ctx, uint8_t tag[16]) {
    unsigned __int128 a0 = ctx->accumulator[0];
    unsigned __int128 a1 = ctx->accumulator[1];
    unsigned __int128 a2 = ctx->accumulator[2];
    unsigned __int128 a3 = ctx->accumulator[3];
    unsigned __int128 a4 = ctx->accumulator[4];
    unsigned __int128 a5 = ctx->accumulator[5];
    unsigned __int128 a6 = ctx->accumulator[6];

    // Pack into 2 128-bit limbs and 1 94-bit limb
    unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
    unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
    unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);

    // Final reduction: if accumulator >= 2^350 - 113, add -(2^350 - 113)
    unsigned __int128 t0 = v0 + 113;
    unsigned __int128 t1 = v1 + (t0 < v0 ? 1 : 0);
    unsigned __int128 t2 = v2 + (t1 < v1 ? 1 : 0);

    if (t2 >> 94) {                       // If accumulator >= 2^350 - 113, then t2 will have its 94th bit set
        final_reduction_taken = 1; // used for benching!!
        v0 = t0;                          // accumulator += 113
        v1 = t1;                          // accumulator += 113
        v2 = t2 & MASK94;                 // accumulator -= 2^350
    }

    // accumulator += s
    v0 += ctx->s;

    // Extract the least significant 128 bits of the accumulator as the tag 
    memcpy(tag, &v0, 16);
}

void poly350_baseline(const uint8_t *message, const uint8_t key[32], size_t msg_size, uint8_t out[16]) {
    Poly350Baseline poly;
    
    poly350_baseline_init(&poly, key);
    poly350_baseline_update(&poly, message, msg_size);
    poly350_baseline_finalize(&poly, out);
}
