#include "chacha_poly350.h"

/*
Fully inlined functions for both ChaCha20 and Poly350 using static inline functions.
*/

#define MASK6  ((((unsigned __int128)1) << 6) - 1)
#define MASK28 ((((unsigned __int128)1) << 28) - 1)
#define MASK50 ((((unsigned __int128)1) << 50) - 1)
#define MASK94 ((((unsigned __int128)1) << 94) - 1)

static const uint32_t CHACHA20_CONSTANTS[4] = {
    0x61707865, 0x3320646e, 0x79622d32, 0x6b206574
};

static inline void QR(uint32_t *a, uint32_t *b, uint32_t *c, uint32_t *d) {
    *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16);
    *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20);
    *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);
    *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25);
}

static inline void CHACHA_DOUBLE_ROUND(uint32_t working_state[16]) {
    QR(&working_state[0], &working_state[4], &working_state[8], &working_state[12]);
    QR(&working_state[1], &working_state[5], &working_state[9], &working_state[13]);
    QR(&working_state[2], &working_state[6], &working_state[10], &working_state[14]);
    QR(&working_state[3], &working_state[7], &working_state[11], &working_state[15]);
    
    QR(&working_state[0], &working_state[5], &working_state[10], &working_state[15]);
    QR(&working_state[1], &working_state[6], &working_state[11], &working_state[12]);
    QR(&working_state[2], &working_state[7], &working_state[8], &working_state[13]);
    QR(&working_state[3], &working_state[4], &working_state[9], &working_state[14]);
}

static inline void CHACHA20(uint32_t working_state[16]) {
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


static inline void POLY350(Poly350Baseline *poly_ctx, const uint8_t *ptr) {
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
    
    unsigned __int128 r0 = poly_ctx->r & MASK50;
    unsigned __int128 r1 = (poly_ctx->r >> 50) & MASK50;
    unsigned __int128 r2 = (poly_ctx->r >> 100);
    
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

void chacha20_poly350_aead_inlined(
    const uint8_t *plaintext,
    const uint8_t key[32],
    const uint8_t nonce[12],
    const uint8_t *aad,
    size_t aad_len,
    size_t ptxt_size,
    uint8_t *out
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

    /* 2. Encrypt plaintext */
    ChaCha20Baseline cipher;
    memcpy(&cipher.state[0], CHACHA20_CONSTANTS, 16);
    memcpy(&cipher.state[4], key, 32);
    cipher.state[12] = 1;
    memcpy(&cipher.state[13], nonce, 12);

    memcpy(out, plaintext, ptxt_size);
    uint8_t keystream[64];
    uint8_t *encryption_ptr = out; 
    size_t remaining_ptxt = ptxt_size;

    while (remaining_ptxt > 0) {
        memcpy(working_state, cipher.state, sizeof(working_state));
        CHACHA20(working_state);
        for (int i = 0; i < 16; ++i) {
            working_state[i] += cipher.state[i];
        }
        memcpy(keystream, working_state, 64);
        size_t chunk_size = remaining_ptxt < 64 ? remaining_ptxt : 64;
        for (size_t i = 0; i < chunk_size; i++) {
            encryption_ptr[i] ^= keystream[i];
        }
        encryption_ptr   += chunk_size;
        remaining_ptxt -= chunk_size;
        cipher.state[12]++;
    }

    /* 3. Build MAC input */
    size_t aad_padded_len = (aad_len + 15) & ~((size_t)15);
    size_t ptxt_padded_len = (ptxt_size + 15) & ~((size_t)15);
    size_t mac_data_len = aad_padded_len + ptxt_padded_len + 16;
    uint8_t *mac_data = calloc(1, mac_data_len);
    uint8_t *mac_data_ptr = mac_data;

    memcpy(mac_data, aad, aad_len);
    memcpy(mac_data + aad_padded_len, out, ptxt_size);
    memcpy(&mac_data[aad_padded_len + ptxt_padded_len], &aad_len, 8);
    memcpy(&mac_data[aad_padded_len + ptxt_padded_len + 8], &ptxt_size, 8);

    /* 4. Compute Tag */
    Poly350Baseline poly_ctx;
    memcpy(&poly_ctx.r, encrypted_nonce, sizeof(poly_ctx.r));
    poly_ctx.r &= ((unsigned __int128)0x0ffffffc0ffffffc << 64) | 0x0ffffffc0fffffff;
    memcpy(&poly_ctx.s, encrypted_nonce + 16, sizeof(poly_ctx.s));
    for (int i = 0; i < 7; i++) {
        poly_ctx.accumulator[i] = 0;
    }

    while (mac_data_len >= 16) {
        POLY350(&poly_ctx, mac_data);
        mac_data += 16;
        mac_data_len -= 16;
    }

    if (mac_data_len > 0) {
        uint8_t pad_block[16] = {0};
        memcpy(pad_block, mac_data, mac_data_len);
        POLY350(&poly_ctx, pad_block);
    }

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
        v1 = t1;
        v2 = t2 & MASK94;
    }

    v0 += poly_ctx.s;
    memcpy(out + ptxt_size, &v0, 16);

    free(mac_data_ptr);
}
