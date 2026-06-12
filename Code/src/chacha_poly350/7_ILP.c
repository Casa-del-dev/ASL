#include "chacha_poly350.h"
#include <immintrin.h>

/*
Precompute powers of r to increase the ILP in the POLY350 function.
*/

#define MASK6  ((((unsigned __int128)1) << 6) - 1)
#define MASK28 ((((unsigned __int128)1) << 28) - 1)
#define MASK50 ((((unsigned __int128)1) << 50) - 1)
#define MASK94 ((((unsigned __int128)1) << 94) - 1)

static inline void QR(uint32_t *restrict a, uint32_t *restrict b, uint32_t *restrict c, uint32_t *restrict d) {
    *a += *b; *d ^= *a; *d = (*d << 16) | (*d >> 16); 
    *c += *d; *b ^= *c; *b = (*b << 12) | (*b >> 20); 
    *a += *b; *d ^= *a; *d = (*d << 8) | (*d >> 24);  
    *c += *d; *b ^= *c; *b = (*b << 7) | (*b >> 25); 
} 

static inline void CHACHA_DOUBLE_ROUND(uint32_t *restrict x0, uint32_t *restrict x1, uint32_t *restrict x2, uint32_t *restrict x3, uint32_t *restrict x4, uint32_t *restrict x5, uint32_t *restrict x6, uint32_t *restrict x7, uint32_t *restrict x8, uint32_t *restrict x9, uint32_t *restrict x10, uint32_t *restrict x11, uint32_t *restrict x12, uint32_t *restrict x13, uint32_t *restrict x14, uint32_t *restrict x15) { 
    QR(x0, x4, x8,  x12); QR(x1, x5, x9,  x13); 
    QR(x2, x6, x10, x14); QR(x3, x7, x11, x15); 
    QR(x0, x5, x10, x15); QR(x1, x6, x11, x12); 
    QR(x2, x7, x8,  x13); QR(x3, x4, x9,  x14); 
}

static inline void CHACHA20(uint32_t *restrict x0, uint32_t *restrict x1, uint32_t *restrict x2, uint32_t *restrict x3, uint32_t *restrict x4, uint32_t *restrict x5, uint32_t *restrict x6, uint32_t *restrict x7, uint32_t *restrict x8, uint32_t *restrict x9, uint32_t *restrict x10, uint32_t *restrict x11, uint32_t *restrict x12, uint32_t *restrict x13, uint32_t *restrict x14, uint32_t *restrict x15) { 
    for (int i = 0; i < 10; i++) {
        CHACHA_DOUBLE_ROUND(x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15);
    }
}

static inline __m256i rotl32_avx2(__m256i x, int n) {
    return _mm256_or_si256(_mm256_slli_epi32(x, n), _mm256_srli_epi32(x, 32 - n));
}

static inline void QR_AVX2(__m256i *restrict a, __m256i *restrict b, __m256i *restrict c, __m256i *restrict d) { 
    *a = _mm256_add_epi32(*a, *b); *d = _mm256_xor_si256(*d, *a); *d = rotl32_avx2(*d, 16); 
    *c = _mm256_add_epi32(*c, *d); *b = _mm256_xor_si256(*b, *c); *b = rotl32_avx2(*b, 12); 
    *a = _mm256_add_epi32(*a, *b); *d = _mm256_xor_si256(*d, *a); *d = rotl32_avx2(*d, 8);  
    *c = _mm256_add_epi32(*c, *d); *b = _mm256_xor_si256(*b, *c); *b = rotl32_avx2(*b, 7);  
}

static inline void CHACHA_DOUBLE_ROUND_AVX2(__m256i *restrict x0, __m256i *restrict x1, __m256i *restrict x2, __m256i *restrict x3, __m256i *restrict x4, __m256i *restrict x5, __m256i *restrict x6, __m256i *restrict x7, __m256i *restrict x8, __m256i *restrict x9, __m256i *restrict x10, __m256i *restrict x11, __m256i *restrict x12, __m256i *restrict x13, __m256i *restrict x14, __m256i *restrict x15) { 
    QR_AVX2(x0, x4, x8,  x12); QR_AVX2(x1, x5, x9,  x13); 
    QR_AVX2(x2, x6, x10, x14); QR_AVX2(x3, x7, x11, x15); 
    QR_AVX2(x0, x5, x10, x15); QR_AVX2(x1, x6, x11, x12); 
    QR_AVX2(x2, x7, x8,  x13); QR_AVX2(x3, x4, x9,  x14); 
}

static inline void CHACHA20_AVX2(__m256i *restrict x0, __m256i *restrict x1, __m256i *restrict x2, __m256i *restrict x3, __m256i *restrict x4, __m256i *restrict x5, __m256i *restrict x6, __m256i *restrict x7, __m256i *restrict x8, __m256i *restrict x9, __m256i *restrict x10, __m256i *restrict x11, __m256i *restrict x12, __m256i *restrict x13, __m256i *restrict x14, __m256i *restrict x15) { 
    for (int i = 0; i < 10; i++) {
        CHACHA_DOUBLE_ROUND_AVX2(x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15);
    }
}

static inline void TRANSPOSE8_EPI32(__m256i r0, __m256i r1, __m256i r2, __m256i r3, __m256i r4, __m256i r5, __m256i r6, __m256i r7, __m256i *restrict o0, __m256i *restrict o1, __m256i *restrict o2, __m256i *restrict o3, __m256i *restrict o4, __m256i *restrict o5, __m256i *restrict o6, __m256i *restrict o7) { \
    __m256i t0 = _mm256_unpacklo_epi32(r0, r1); __m256i t1 = _mm256_unpackhi_epi32(r0, r1); 
    __m256i t2 = _mm256_unpacklo_epi32(r2, r3); __m256i t3 = _mm256_unpackhi_epi32(r2, r3); 
    __m256i t4 = _mm256_unpacklo_epi32(r4, r5); __m256i t5 = _mm256_unpackhi_epi32(r4, r5); 
    __m256i t6 = _mm256_unpacklo_epi32(r6, r7); __m256i t7 = _mm256_unpackhi_epi32(r6, r7); 
    
    __m256i u0 = _mm256_unpacklo_epi64(t0, t2); __m256i u1 = _mm256_unpackhi_epi64(t0, t2); 
    __m256i u2 = _mm256_unpacklo_epi64(t1, t3); __m256i u3 = _mm256_unpackhi_epi64(t1, t3); 
    __m256i u4 = _mm256_unpacklo_epi64(t4, t6); __m256i u5 = _mm256_unpackhi_epi64(t4, t6); 
    __m256i u6 = _mm256_unpacklo_epi64(t5, t7); __m256i u7 = _mm256_unpackhi_epi64(t5, t7); 
    
    *o0 = _mm256_permute2x128_si256(u0, u4, 0x20); *o4 = _mm256_permute2x128_si256(u0, u4, 0x31); 
    *o1 = _mm256_permute2x128_si256(u1, u5, 0x20); *o5 = _mm256_permute2x128_si256(u1, u5, 0x31); 
    *o2 = _mm256_permute2x128_si256(u2, u6, 0x20); *o6 = _mm256_permute2x128_si256(u2, u6, 0x31); 
    *o3 = _mm256_permute2x128_si256(u3, u7, 0x20); *o7 = _mm256_permute2x128_si256(u3, u7, 0x31); 
}

static inline void CHACHA20_BLOCKS8_AVX2(uint8_t* restrict out, const uint8_t* restrict in, uint32_t c0, uint32_t c1, uint32_t c2, uint32_t c3, uint32_t c4, uint32_t c5, uint32_t c6, uint32_t c7, uint32_t c8, uint32_t c9, uint32_t c10, uint32_t c11, uint32_t c12, uint32_t c13, uint32_t c14, uint32_t c15) { 
    const __m256i c0v = _mm256_set1_epi32(c0); const __m256i c1v = _mm256_set1_epi32(c1); 
    const __m256i c2v = _mm256_set1_epi32(c2); const __m256i c3v = _mm256_set1_epi32(c3); 
    const __m256i c4v = _mm256_set1_epi32(c4); const __m256i c5v = _mm256_set1_epi32(c5); 
    const __m256i c6v = _mm256_set1_epi32(c6); const __m256i c7v = _mm256_set1_epi32(c7); 
    const __m256i c8v = _mm256_set1_epi32(c8); const __m256i c9v = _mm256_set1_epi32(c9); 
    const __m256i c10v = _mm256_set1_epi32(c10); const __m256i c11v = _mm256_set1_epi32(c11); 
    const __m256i c13v = _mm256_set1_epi32(c13); const __m256i c14v = _mm256_set1_epi32(c14); 
    const __m256i c15v = _mm256_set1_epi32(c15);
    const __m256i ctr = _mm256_add_epi32(_mm256_set1_epi32(c12), _mm256_setr_epi32(0, 1, 2, 3, 4, 5, 6, 7));
    
    __m256i x0 = c0v; __m256i x1 = c1v; __m256i x2 = c2v; __m256i x3 = c3v; 
    __m256i x4 = c4v; __m256i x5 = c5v; __m256i x6 = c6v; __m256i x7 = c7v; 
    __m256i x8 = c8v; __m256i x9 = c9v; __m256i x10 = c10v; __m256i x11 = c11v; 
    __m256i x12 = ctr; __m256i x13 = c13v; __m256i x14 = c14v; __m256i x15 = c15v; 
    
    CHACHA20_AVX2(&x0, &x1, &x2, &x3, &x4, &x5, &x6, &x7, &x8, &x9, &x10, &x11, &x12, &x13, &x14, &x15);
    
    x0 = _mm256_add_epi32(x0, c0v); x1 = _mm256_add_epi32(x1, c1v); 
    x2 = _mm256_add_epi32(x2, c2v); x3 = _mm256_add_epi32(x3, c3v); 
    x4 = _mm256_add_epi32(x4, c4v); x5 = _mm256_add_epi32(x5, c5v); 
    x6 = _mm256_add_epi32(x6, c6v); x7 = _mm256_add_epi32(x7, c7v); 
    x8 = _mm256_add_epi32(x8, c8v); x9 = _mm256_add_epi32(x9, c9v); 
    x10 = _mm256_add_epi32(x10, c10v); x11 = _mm256_add_epi32(x11, c11v); 
    x12 = _mm256_add_epi32(x12, ctr); x13 = _mm256_add_epi32(x13, c13v); 
    x14 = _mm256_add_epi32(x14, c14v); x15 = _mm256_add_epi32(x15, c15v); 
    
    __m256i y0, y1, y2, y3, y4, y5, y6, y7; 
    __m256i z0, z1, z2, z3, z4, z5, z6, z7; 
    TRANSPOSE8_EPI32(x0, x1, x2, x3, x4, x5, x6, x7, &y0, &y1, &y2, &y3, &y4, &y5, &y6, &y7);
    TRANSPOSE8_EPI32(x8, x9, x10, x11, x12, x13, x14, x15, &z0, &z1, &z2, &z3, &z4, &z5, &z6, &z7); 
    
    _mm256_store_si256((__m256i *)(out +   0), _mm256_xor_si256(_mm256_load_si256((const __m256i *)(in +   0)), y0)); 
    _mm256_store_si256((__m256i *)(out +  32), _mm256_xor_si256(_mm256_load_si256((const __m256i *)(in +  32)), z0)); 
    _mm256_store_si256((__m256i *)(out +  64), _mm256_xor_si256(_mm256_load_si256((const __m256i *)(in +  64)), y1)); 
    _mm256_store_si256((__m256i *)(out +  96), _mm256_xor_si256(_mm256_load_si256((const __m256i *)(in +  96)), z1)); 
    _mm256_store_si256((__m256i *)(out + 128), _mm256_xor_si256(_mm256_load_si256((const __m256i *)(in + 128)), y2)); 
    _mm256_store_si256((__m256i *)(out + 160), _mm256_xor_si256(_mm256_load_si256((const __m256i *)(in + 160)), z2)); 
    _mm256_store_si256((__m256i *)(out + 192), _mm256_xor_si256(_mm256_load_si256((const __m256i *)(in + 192)), y3)); 
    _mm256_store_si256((__m256i *)(out + 224), _mm256_xor_si256(_mm256_load_si256((const __m256i *)(in + 224)), z3)); 
    _mm256_store_si256((__m256i *)(out + 256), _mm256_xor_si256(_mm256_load_si256((const __m256i *)(in + 256)), y4)); 
    _mm256_store_si256((__m256i *)(out + 288), _mm256_xor_si256(_mm256_load_si256((const __m256i *)(in + 288)), z4)); 
    _mm256_store_si256((__m256i *)(out + 320), _mm256_xor_si256(_mm256_load_si256((const __m256i *)(in + 320)), y5)); 
    _mm256_store_si256((__m256i *)(out + 352), _mm256_xor_si256(_mm256_load_si256((const __m256i *)(in + 352)), z5)); 
    _mm256_store_si256((__m256i *)(out + 384), _mm256_xor_si256(_mm256_load_si256((const __m256i *)(in + 384)), y6)); 
    _mm256_store_si256((__m256i *)(out + 416), _mm256_xor_si256(_mm256_load_si256((const __m256i *)(in + 416)), z6)); 
    _mm256_store_si256((__m256i *)(out + 448), _mm256_xor_si256(_mm256_load_si256((const __m256i *)(in + 448)), y7)); 
    _mm256_store_si256((__m256i *)(out + 480), _mm256_xor_si256(_mm256_load_si256((const __m256i *)(in + 480)), z7));
}

static inline void POLY350(unsigned __int128* acc, const unsigned __int128 r0, const unsigned __int128 r1, const unsigned __int128 r2, const uint8_t *p) {
    uint64_t _blo, _bhi;
    memcpy(&_blo, p, 8); memcpy(&_bhi, p + 8, 8);
    unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
    
    unsigned __int128 a0 = acc[0] + (_n & MASK50);
    unsigned __int128 a1 = acc[1] + ((_n >> 50) & MASK50);
    unsigned __int128 a2 = acc[2] + ((_n >> 100) + (((unsigned __int128)1) << 28));
    unsigned __int128 a3 = acc[3];
    unsigned __int128 a4 = acc[4];
    unsigned __int128 a5 = acc[5];
    unsigned __int128 a6 = acc[6];
    
    a1 += a0 >> 50; a0 &= MASK50;
    a2 += a1 >> 50; a1 &= MASK50;
    a3 += a2 >> 50; a2 &= MASK50;
    a4 += a3 >> 50; a3 &= MASK50;
    a5 += a4 >> 50; a4 &= MASK50;
    a6 += a5 >> 50; a5 &= MASK50;
    
    unsigned __int128 _p0 = a0 * r0;
    unsigned __int128 _p1 = a0 * r1 + a1 * r0;
    unsigned __int128 _p2 = a0 * r2 + a1 * r1 + a2 * r0;
    unsigned __int128 _p3 = a1 * r2 + a2 * r1 + a3 * r0;
    unsigned __int128 _p4 = a2 * r2 + a3 * r1 + a4 * r0;
    unsigned __int128 _p5 = a3 * r2 + a4 * r1 + a5 * r0;
    unsigned __int128 _p6 = a4 * r2 + a5 * r1 + a6 * r0;
    unsigned __int128 _p7 = a5 * r2 + a6 * r1;
    unsigned __int128 _p8 = a6 * r2;

    _p0 += _p7 * 113;
    _p1 += _p8 * 113;
    
    _p1 += _p0 >> 50; a0 = _p0 & MASK50;
    _p2 += _p1 >> 50; a1 = _p1 & MASK50;
    _p3 += _p2 >> 50; a2 = _p2 & MASK50;
    _p4 += _p3 >> 50; a3 = _p3 & MASK50;
    _p5 += _p4 >> 50; a4 = _p4 & MASK50;
    _p6 += _p5 >> 50; a5 = _p5 & MASK50;
    
    a0 += (_p6 >> 50) * 113;
    a6 = _p6 & MASK50;
    
    a1 += a0 >> 50; a0 &= MASK50;
    a2 += a1 >> 50; a1 &= MASK50;
    a3 += a2 >> 50; a2 &= MASK50;
    a4 += a3 >> 50; a3 &= MASK50;
    a5 += a4 >> 50; a4 &= MASK50;
    a6 += a5 >> 50; a5 &= MASK50;
    
    acc[0] = a0; acc[1] = a1; acc[2] = a2; acc[3] = a3;
    acc[4] = a4; acc[5] = a5; acc[6] = a6;
}

static inline void POWERS_PRECOMPUTE(const unsigned __int128 *restrict a, const unsigned __int128 *restrict b, unsigned __int128 *restrict out) {
    unsigned __int128 p[14] = {0};
    
    for (int i = 0; i < 7; i++) {
        for (int j = 0; j < 7; j++) {
            p[i+j] += a[i] * b[j];
        }
    }
    
    for (int i = 7; i < 14; i++) {
        p[i-7] += p[i] * 113;
    }
    
    unsigned __int128 c = 0;
    for (int i = 0; i < 7; i++) {
        p[i] += c;
        c = p[i] >> 50;
        out[i] = p[i] & MASK50;
    }
    
    out[0] += c * 113;
    
    for (int i = 0; i < 6; i++) {
        out[i+1] += out[i] >> 50;
        out[i] &= MASK50;
    }
}

static inline void POLY350_4X(unsigned __int128 *restrict acc, const unsigned __int128 r_pow[restrict 4][7], const uint8_t *restrict b0, const uint8_t *restrict b1, const uint8_t *restrict b2, const uint8_t *restrict b3) {
    unsigned __int128 m[4][3];
    const uint8_t* blocks[4] = {b0, b1, b2, b3};
    
    for(int i = 0; i < 4; i++) {
        uint64_t _blo, _bhi;
        memcpy(&_blo, blocks[i], 8); memcpy(&_bhi, blocks[i] + 8, 8);
        unsigned __int128 _n = (((unsigned __int128)_bhi) << 64) | _blo;
        m[i][0] = _n & MASK50;
        m[i][1] = (_n >> 50) & MASK50;
        m[i][2] = (_n >> 100) + (((unsigned __int128)1) << 28);
    }
    
    unsigned __int128 T[7];
    T[0] = acc[0] + m[0][0]; T[1] = acc[1] + m[0][1]; T[2] = acc[2] + m[0][2];
    T[3] = acc[3]; T[4] = acc[4]; T[5] = acc[5]; T[6] = acc[6];
    
    for(int i = 0; i < 6; i++) {
        T[i+1] += T[i] >> 50;
        T[i] &= MASK50;
    }
    
    unsigned __int128 P[14] = {0};
    
    for(int i = 0; i < 7; i++) {
        for(int j = 0; j < 7; j++) P[i+j] += T[i] * r_pow[3][j];
    }
    for(int i = 0; i < 3; i++) {
        for(int j = 0; j < 7; j++) P[i+j] += m[1][i] * r_pow[2][j];
        for(int j = 0; j < 7; j++) P[i+j] += m[2][i] * r_pow[1][j];
        for(int j = 0; j < 7; j++) P[i+j] += m[3][i] * r_pow[0][j];
    }
    
    for (int i = 7; i < 14; i++) {
        P[i-7] += P[i] * 113;
    }
    
    unsigned __int128 c = 0;
    for (int i = 0; i < 7; i++) {
        P[i] += c;
        c = P[i] >> 50;
        acc[i] = P[i] & MASK50;
    }
    
    acc[0] += c * 113;
    for (int i = 0; i < 6; i++) {
        acc[i+1] += acc[i] >> 50; 
        acc[i] &= MASK50;
    }
}

void chacha20_poly350_aead_ilp(
    const uint8_t *restrict plaintext,
    const uint8_t *restrict key,
    const uint8_t *restrict nonce,
    const uint8_t *restrict aad,
    size_t aad_len,
    size_t ptxt_size,
    uint8_t *restrict out
) {
    /* 1. Poly350 one-time key generation */
    const uint32_t c0 = 0x61707865, c1 = 0x3320646e, c2 = 0x79622d32, c3 = 0x6b206574;
    uint32_t c4, c5, c6, c7, c8, c9, c10, c11;
    memcpy(&c4, key, 4); memcpy(&c5, key + 4, 4); memcpy(&c6, key + 8, 4); memcpy(&c7, key + 12, 4);
    memcpy(&c8, key + 16, 4); memcpy(&c9, key + 20, 4); memcpy(&c10, key + 24, 4); memcpy(&c11, key + 28, 4);
    
    uint32_t c12 = 0;
    uint32_t c13, c14, c15;
    memcpy(&c13, nonce, 4); memcpy(&c14, nonce + 4, 4); memcpy(&c15, nonce + 8, 4);

    uint32_t x0 = c0, x1 = c1, x2 = c2, x3 = c3;
    uint32_t x4 = c4, x5 = c5, x6 = c6, x7 = c7;
    uint32_t x8 = c8, x9 = c9, x10 = c10, x11 = c11;
    uint32_t x12 = c12, x13 = c13, x14 = c14, x15 = c15;
    CHACHA20(&x0, &x1, &x2, &x3, &x4, &x5, &x6, &x7, &x8, &x9, &x10, &x11, &x12, &x13, &x14, &x15);
 
    /* 2. Setup Poly350 Context */
    uint64_t lo = ((uint64_t)(x1 + c1) << 32) | (uint64_t)(x0 + c0);
    uint64_t hi = ((uint64_t)(x3 + c3) << 32) | (uint64_t)(x2 + c2);
    unsigned __int128 r = ((unsigned __int128)hi << 64) | lo;
    r &= ((unsigned __int128)0x0ffffffc0ffffffc << 64) | 0x0ffffffc0fffffff;

    lo = ((uint64_t)(x5 + c5) << 32) | (uint64_t)(x4 + c4);
    hi = ((uint64_t)(x7 + c7) << 32) | (uint64_t)(x6 + c6);
    const unsigned __int128 s = ((unsigned __int128)hi << 64) | lo;

    const unsigned __int128 r0 = r & MASK50;
    const unsigned __int128 r1 = (r >> 50) & MASK50;
    const unsigned __int128 r2 = (r >> 100);
    unsigned __int128 acc[7] = {0};
    
    /* 3. Precompute powers of r */
    unsigned __int128 r_pow[4][7] = {0};
    r_pow[0][0] = r0; r_pow[0][1] = r1; r_pow[0][2] = r2;       // r^1 
    POWERS_PRECOMPUTE(r_pow[0], r_pow[0], r_pow[1]);            // r^2
    POWERS_PRECOMPUTE(r_pow[1], r_pow[0], r_pow[2]);            // r^3
    POWERS_PRECOMPUTE(r_pow[2], r_pow[0], r_pow[3]);            // r^4

    /* 4. Process AAD */
    size_t remaining_aad = aad_len;
    while (remaining_aad >= 64) {
        POLY350_4X(acc, r_pow, aad, aad + 16, aad + 32, aad + 48);
        aad += 64;
        remaining_aad -= 64;
    }
    while (remaining_aad >= 16) {
        POLY350(acc, r0, r1, r2, aad);
        aad += 16;
        remaining_aad -= 16;
    }
    if (remaining_aad > 0) {
        uint8_t pad_block[16] = {0};
        memcpy(pad_block, aad, remaining_aad);
        POLY350(acc, r0, r1, r2, pad_block);
    }

    c12 = 1;
    size_t remaining_ptxt = ptxt_size;

    /* 5. Interleave Encrypt and MAC Ciphertext */
    while (remaining_ptxt >= 512) {
        // Encrypt Plaintext
        CHACHA20_BLOCKS8_AVX2(out, plaintext, c0, c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14, c15);
        
        // MAC the Ciphertexts
        for (int i = 0; i < 512; i += 64) {
            POLY350_4X(acc, r_pow, out + i, out + i + 16, out + i + 32, out + i + 48);
        }

        out += 512;
        plaintext += 512;
        c12 += 8;
        remaining_ptxt -= 512;
    }

    // Scalar fallback for CHACHA20
    while (remaining_ptxt >= 64) {
        // Encrypt Plaintext
        x0 = c0; x1 = c1; x2 = c2; x3 = c3;
        x4 = c4; x5 = c5; x6 = c6; x7 = c7;
        x8 = c8; x9 = c9; x10 = c10; x11 = c11;
        x12 = c12; x13 = c13; x14 = c14; x15 = c15;
        CHACHA20(&x0, &x1, &x2, &x3, &x4, &x5, &x6, &x7, &x8, &x9, &x10, &x11, &x12, &x13, &x14, &x15);

        uint32_t block[16];
        memcpy(block, plaintext, 64);
        block[0] ^= x0+c0; block[1] ^= x1+c1; block[2] ^= x2+c2; block[3] ^= x3+c3;
        block[4] ^= x4+c4; block[5] ^= x5+c5; block[6] ^= x6+c6; block[7] ^= x7+c7;
        block[8] ^= x8+c8; block[9] ^= x9+c9; block[10] ^= x10+c10; block[11] ^= x11+c11;
        block[12] ^= x12+c12; block[13] ^= x13+c13; block[14] ^= x14+c14; block[15] ^= x15+c15;
        memcpy(out, block, 64);

        // MAC the Ciphertext
        POLY350_4X(acc, r_pow, out, out + 16, out + 32, out + 48);

        out += 64;
        plaintext += 64;
        c12++;
        remaining_ptxt -= 64;
    }

    // Partial final block (if any)
    if (remaining_ptxt > 0) {
        // Encrypt Plaintext
        x0 = c0; x1 = c1; x2 = c2; x3 = c3;
        x4 = c4; x5 = c5; x6 = c6; x7 = c7;
        x8 = c8; x9 = c9; x10 = c10; x11 = c11;
        x12 = c12; x13 = c13; x14 = c14; x15 = c15;
        CHACHA20(&x0, &x1, &x2, &x3, &x4, &x5, &x6, &x7, &x8, &x9, &x10, &x11, &x12, &x13, &x14, &x15);

        uint32_t stream[16];
        stream[0] = x0+c0; stream[1] = x1+c1; stream[2] = x2+c2; stream[3] = x3+c3;
        stream[4] = x4+c4; stream[5] = x5+c5; stream[6] = x6+c6; stream[7] = x7+c7;
        stream[8] = x8+c8; stream[9] = x9+c9; stream[10]= x10+c10; stream[11]= x11+c11;
        stream[12]= x12+c12; stream[13]= x13+c13; stream[14]= x14+c14; stream[15]= x15+c15;

        uint8_t *stream_bytes = (uint8_t *)stream;
        for (size_t i = 0; i < remaining_ptxt; ++i) {
            out[i] = plaintext[i] ^ stream_bytes[i];
        }

        // MAC the Ciphertext
        size_t poly_offset = 0;
        while (poly_offset + 16 <= remaining_ptxt) {
            POLY350(acc, r0, r1, r2, out + poly_offset);
            poly_offset += 16;
        }
        if (poly_offset < remaining_ptxt) {
            uint8_t pad_block[16] = {0};
            memcpy(pad_block, out + poly_offset, remaining_ptxt - poly_offset);
            POLY350(acc, r0, r1, r2, pad_block);
        }

        out += remaining_ptxt;
        plaintext += remaining_ptxt;
        c12++;
    }

    /* 6. Process Lengths */
    uint64_t len_block[2] = { aad_len, ptxt_size };
    POLY350(acc, r0, r1, r2, (uint8_t*)len_block);

    /* 7. Compute Tag */
    unsigned __int128 a0 = acc[0];
    unsigned __int128 a1 = acc[1];
    unsigned __int128 a2 = acc[2]; 
    unsigned __int128 a3 = acc[3];
    unsigned __int128 a4 = acc[4]; 
    unsigned __int128 a5 = acc[5]; 
    unsigned __int128 a6 = acc[6];

    unsigned __int128 v0 = a0 | (a1 << 50) | ((a2 & MASK28) << 100);
    unsigned __int128 v1 = (a2 >> 28) | (a3 << 22) | (a4 << 72) | ((a5 & MASK6) << 122);
    unsigned __int128 v2 = (a5 >> 6)  | (a6 << 44);

    unsigned __int128 t0 = v0 + 113;
    unsigned __int128 t1 = v1 + (t0 < v0 ? 1 : 0);
    unsigned __int128 t2 = v2 + (t1 < v1 ? 1 : 0);

    if (t2 >> 94) {
        v0 = t0;
    }

    v0 += s;
    memcpy(out, &v0, 16);
}