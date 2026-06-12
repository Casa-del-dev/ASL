#include "chacha_poly350.h"

/*
Loop unrolling of the encryption and MAC processing part.
*/

#define MASK6  ((((unsigned __int128)1) << 6) - 1)
#define MASK28 ((((unsigned __int128)1) << 28) - 1)
#define MASK50 ((((unsigned __int128)1) << 50) - 1)
#define MASK94 ((((unsigned __int128)1) << 94) - 1)

static const uint32_t CHACHA20_CONSTANTS[4] = {
    0x61707865, 0x3320646e, 0x79622d32, 0x6b206574
};

static inline __attribute__((always_inline)) void QR(uint32_t *a, uint32_t *b, uint32_t *c, uint32_t *d) {
    *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
    *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
    *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
    *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
}

static inline __attribute__((always_inline)) void CHACHA_DOUBLE_ROUND(uint32_t working_state[16]) {
    QR(&working_state[0], &working_state[4], &working_state[8], &working_state[12]);
    QR(&working_state[1], &working_state[5], &working_state[9], &working_state[13]);
    QR(&working_state[2], &working_state[6], &working_state[10], &working_state[14]);
    QR(&working_state[3], &working_state[7], &working_state[11], &working_state[15]);
    
    QR(&working_state[0], &working_state[5], &working_state[10], &working_state[15]);
    QR(&working_state[1], &working_state[6], &working_state[11], &working_state[12]);
    QR(&working_state[2], &working_state[7], &working_state[8], &working_state[13]);
    QR(&working_state[3], &working_state[4], &working_state[9], &working_state[14]);
}

static inline __attribute__((always_inline)) void CHACHA20(uint32_t working_state[16]) {
    CHACHA_DOUBLE_ROUND(working_state);
    CHACHA_DOUBLE_ROUND(working_state);
    CHACHA_DOUBLE_ROUND(working_state);
    CHACHA_DOUBLE_ROUND(working_state);
    CHACHA_DOUBLE_ROUND(working_state);
    CHACHA_DOUBLE_ROUND(working_state);
    CHACHA_DOUBLE_ROUND(working_state);
    CHACHA_DOUBLE_ROUND(working_state);
    CHACHA_DOUBLE_ROUND(working_state);
    CHACHA_DOUBLE_ROUND(working_state);
}


static inline __attribute__((always_inline)) void POLY350(Poly350Baseline *poly_ctx, const uint8_t *ptr, unsigned __int128 r0, unsigned __int128 r1, unsigned __int128 r2) {
    unsigned __int128 n;
    memcpy(&n, ptr, sizeof(n));
    
    unsigned __int128 m0 = n & MASK50;
    unsigned __int128 m1 = (n >> 50) & MASK50;
    unsigned __int128 m2 = (n >> 100);
    
    m2 += ((unsigned __int128)1 << 28);
    
    poly_ctx->accumulator[0] += m0;
    poly_ctx->accumulator[1] += m1;
    poly_ctx->accumulator[2] += m2;
    
    for (int i = 0; i < 6; i++) {
        poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
        poly_ctx->accumulator[i] &= MASK50;
    }
    
    unsigned __int128 p0 = poly_ctx->accumulator[0] * r0;
    unsigned __int128 p1 = poly_ctx->accumulator[0] * r1 + poly_ctx->accumulator[1] * r0;
    unsigned __int128 p2 = poly_ctx->accumulator[0] * r2 + poly_ctx->accumulator[1] * r1 + poly_ctx->accumulator[2] * r0;
    unsigned __int128 p3 = poly_ctx->accumulator[1] * r2 + poly_ctx->accumulator[2] * r1 + poly_ctx->accumulator[3] * r0;
    unsigned __int128 p4 = poly_ctx->accumulator[2] * r2 + poly_ctx->accumulator[3] * r1 + poly_ctx->accumulator[4] * r0;
    unsigned __int128 p5 = poly_ctx->accumulator[3] * r2 + poly_ctx->accumulator[4] * r1 + poly_ctx->accumulator[5] * r0;
    unsigned __int128 p6 = poly_ctx->accumulator[4] * r2 + poly_ctx->accumulator[5] * r1 + poly_ctx->accumulator[6] * r0;
    unsigned __int128 p7 = poly_ctx->accumulator[5] * r2 + poly_ctx->accumulator[6] * r1;
    unsigned __int128 p8 = poly_ctx->accumulator[6] * r2;
    
    p0 += p7 * 113;
    p1 += p8 * 113;
    
    p1 += p0 >> 50; poly_ctx->accumulator[0] = p0 & MASK50;
    p2 += p1 >> 50; poly_ctx->accumulator[1] = p1 & MASK50;
    p3 += p2 >> 50; poly_ctx->accumulator[2] = p2 & MASK50;
    p4 += p3 >> 50; poly_ctx->accumulator[3] = p3 & MASK50;
    p5 += p4 >> 50; poly_ctx->accumulator[4] = p4 & MASK50;
    p6 += p5 >> 50; poly_ctx->accumulator[5] = p5 & MASK50;
    
    poly_ctx->accumulator[0] += (p6 >> 50) * 113;
    poly_ctx->accumulator[6] = p6 & MASK50;
    
    for (int i = 0; i < 6; i++) {
        poly_ctx->accumulator[i + 1] += poly_ctx->accumulator[i] >> 50;
        poly_ctx->accumulator[i] &= MASK50;
    }
}

void chacha20_poly350_aead_unroll(
    const uint8_t *restrict plaintext,
    const uint8_t *restrict key,
    const uint8_t *restrict nonce,
    const uint8_t *restrict aad,
    size_t aad_len,
    size_t ptxt_size,
    uint8_t *restrict out
) {
    /* 1. Poly350 one-time key generation */
    uint8_t encrypted_nonce[64];
    ChaCha20Baseline ctx_key;

    memcpy(&ctx_key.state[0], CHACHA20_CONSTANTS, 16);
    memcpy(&ctx_key.state[4], key, 32);
    ctx_key.state[12] = 0;
    memcpy(&ctx_key.state[13], nonce, 12);    

    uint32_t working_state[16];
    memcpy(working_state, ctx_key.state, sizeof(working_state));
    CHACHA20(working_state);

    for (int i = 0; i < 16; ++i) {
        working_state[i] += ctx_key.state[i];
    }
    memcpy(encrypted_nonce, working_state, 64);

    /* 2. Setup Poly350 Context */
    Poly350Baseline poly_ctx;
    unsigned __int128 r;
    memcpy(&r, encrypted_nonce, sizeof(r));
    r &= ((unsigned __int128)0x0ffffffc0ffffffc << 64) | 0x0ffffffc0fffffff;
    unsigned __int128 r0 = r & MASK50;
    unsigned __int128 r1 = (r >> 50) & MASK50;
    unsigned __int128 r2 = (r >> 100);
    memcpy(&poly_ctx.s, encrypted_nonce + 16, sizeof(poly_ctx.s));
    for (int i = 0; i < 7; i++) {
        poly_ctx.accumulator[i] = 0;
    }

    /* 3. Process AAD */
    const uint8_t *restrict aad_ptr = aad;
    size_t remaining_aad = aad_len;
    while (remaining_aad >= 16) {
        POLY350(&poly_ctx, aad_ptr, r0, r1, r2);
        aad_ptr += 16;
        remaining_aad -= 16;
    }
    if (remaining_aad > 0) {
        uint8_t pad_block[16] = {0};
        memcpy(pad_block, aad_ptr, remaining_aad);
        POLY350(&poly_ctx, pad_block, r0, r1, r2);
    }

    /* 4. Interleave Encrypt and MAC Ciphertext */
    ctx_key.state[12] = 1;
    size_t remaining_ptxt = ptxt_size;

    const size_t full_blocks_len = remaining_ptxt & ~((size_t)63);
    const uint8_t *end_full_blocks = plaintext + full_blocks_len;

    while (plaintext < end_full_blocks) {
        // Encrypt Plaintext
        for (int i = 0; i < 16; ++i) working_state[i] = ctx_key.state[i];
        CHACHA20(working_state);

        uint32_t keystream[16];
        memcpy(keystream, plaintext, 64);
        keystream[0]  ^= working_state[0]  + ctx_key.state[0];
        keystream[1]  ^= working_state[1]  + ctx_key.state[1];
        keystream[2]  ^= working_state[2]  + ctx_key.state[2];
        keystream[3]  ^= working_state[3]  + ctx_key.state[3];
        keystream[4]  ^= working_state[4]  + ctx_key.state[4];
        keystream[5]  ^= working_state[5]  + ctx_key.state[5];
        keystream[6]  ^= working_state[6]  + ctx_key.state[6];
        keystream[7]  ^= working_state[7]  + ctx_key.state[7];
        keystream[8]  ^= working_state[8]  + ctx_key.state[8];
        keystream[9]  ^= working_state[9]  + ctx_key.state[9];
        keystream[10] ^= working_state[10] + ctx_key.state[10];
        keystream[11] ^= working_state[11] + ctx_key.state[11];
        keystream[12] ^= working_state[12] + ctx_key.state[12];
        keystream[13] ^= working_state[13] + ctx_key.state[13];
        keystream[14] ^= working_state[14] + ctx_key.state[14];
        keystream[15] ^= working_state[15] + ctx_key.state[15];
        memcpy(out, keystream, 64);

        // MAC the Ciphertexts
        POLY350(&poly_ctx, out, r0, r1, r2);
        POLY350(&poly_ctx, out + 16, r0, r1, r2);
        POLY350(&poly_ctx, out + 32, r0, r1, r2);
        POLY350(&poly_ctx, out + 48, r0, r1, r2);

        out += 64;
        plaintext += 64;
        ctx_key.state[12]++;
    }

    remaining_ptxt = ptxt_size - full_blocks_len;

    // Partial final block (if any)
    if (remaining_ptxt > 0) {
        // Encrypt Plaintext
        for (int i = 0; i < 16; ++i) working_state[i] = ctx_key.state[i];
        CHACHA20(working_state);
        for (int i = 0; i < 16; ++i) working_state[i] += ctx_key.state[i];

        uint8_t *ws_bytes = (uint8_t *)working_state;
        for (size_t i = 0; i < remaining_ptxt; ++i) {
            out[i] = plaintext[i] ^ ws_bytes[i];
        }

        // MAC the Ciphertexts
        size_t poly_offset = 0;
        while (poly_offset + 16 <= remaining_ptxt) {
            POLY350(&poly_ctx, out + poly_offset, r0, r1, r2);
            poly_offset += 16;
        }
        
        if (poly_offset < remaining_ptxt) {
            uint8_t pad_block[16] = {0};
            memcpy(pad_block, out + poly_offset, remaining_ptxt - poly_offset);
            POLY350(&poly_ctx, pad_block, r0, r1, r2);
        }

        out += remaining_ptxt;
        plaintext += remaining_ptxt;
        ctx_key.state[12]++;
    }

    /* 5. Process Lengths */
    uint8_t len_block[16] = {0};
    memcpy(len_block, &aad_len, 8);
    memcpy(len_block + 8, &ptxt_size, 8);
    POLY350(&poly_ctx, len_block, r0, r1, r2);

    /* 6. Compute Tag */
    unsigned __int128 a0 = poly_ctx.accumulator[0];
    unsigned __int128 a1 = poly_ctx.accumulator[1];
    unsigned __int128 a2 = poly_ctx.accumulator[2];
    unsigned __int128 a3 = poly_ctx.accumulator[3];
    unsigned __int128 a4 = poly_ctx.accumulator[4];
    unsigned __int128 a5 = poly_ctx.accumulator[5];
    unsigned __int128 a6 = poly_ctx.accumulator[6];

    unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
    unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
    unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);

    unsigned __int128 t0 = v0 + 113;
    unsigned __int128 t1 = v1 + (t0 < v0 ? 1 : 0);
    unsigned __int128 t2 = v2 + (t1 < v1 ? 1 : 0);

    if (t2 >> 94) {
        v0 = t0;
    }

    v0 += poly_ctx.s;
    memcpy(out, &v0, 16);
}
