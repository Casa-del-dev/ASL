#include "chacha_poly1305.h"
#include <immintrin.h>
//assume little-endian for this implementation, as specified by the RFC

/*
Basic_opt.c
1. Code motion: moved loop-invariant Poly1305 constants outside the loop.
2. Scalar replacement: kept reused state and accumulator values in local variables.
3. Reduced instruction count: replaced manual byte packing/unpacking with memcpy.
4. Wider scalar operations: processed full ChaCha20 blocks as 32-bit words instead of bytes.
5. Reduced temporary memory: avoided unnecessary byte buffers where possible.
6. Loop simplification: removed unnecessary partial-block handling after padding.

Aliasing.c
1. Code motion: moved loop-invariant ChaCha20 state words and Poly1305 constants outside hot loops.
2. Scalar replacement: replaced working_state[16] with x0...x15 register-friendly locals.
3. Hot-loop memcpy removal: removed per-block memcpy between cipher, working_state, and out.
4. Noalias pointers: added restrict so the compiler can assume plaintext and out do not overlap.
5. Scalar state constants: replaced repeated cipher[16] memory accesses with c0...c15 locals.
6. Scalar counter: replaced cipher[12]++ with local c12++.
7. Direct block output: writes encrypted 32-bit words directly to out.
8. Safe 32-bit loads/stores: replaced uint8_t* to uint32_t* casts with load32_le/store32_le.
9. Loop cleanup: replaced cycles/remainder logic with full_blocks_size and one partial-block path.
10. Keystream helper: added raw ChaCha20 block generation for the Poly1305 counter-0 key.
11. Correct AEAD counters: uses counter 0 for Poly1305 key and counter 1 for encryption.
12. Streaming Poly1305: process AAD/ciphertext/lengths directly instead of building mac_data.
13. Heap-buffer removal: removed calloc/free and the temporary padded MAC buffer.
14. Extra-copy elimination: Poly1305 reads ciphertext directly from out instead of copying it first.
15. Stack length block: builds aad_len || ciphertext_len in a 16-byte stack buffer.

Advanced_opt.c
1. Streaming Poly1305: process AAD/ciphertext/lengths directly instead of building mac_data.
2. Heap-buffer removal: removed calloc/free and the temporary padded MAC buffer.
3. Extra-copy elimination: Poly1305 reads ciphertext directly from out instead of copying it first.
4. Scalar ChaCha state: replaced working_state[16] with x0...x15 register-friendly locals.
5. Hot-loop memcpy removal: removed per-block memcpy between cipher, working_state, and out.
6. Noalias pointers: added restrict so the compiler can assume plaintext and out do not overlap.
7. Scalar counter/state constants: replaced cipher[16] memory accesses with c0...c15 and c12++.
8. Partial-block cleanup: generate keystream and XOR remaining bytes directly.
9. Manual round unroll: expanded the 10 ChaCha double-round loop to reduce loop overhead.

Intrinsics.c
1. Added AVX2 intrinsics for ChaCha20 block generation.
2. Processed 8 independent ChaCha20 blocks in parallel using __m256i lanes.
3. Vectorized ChaCha quarter rounds with _mm256_add_epi32, _mm256_xor_si256, and AVX2 shift/or rotations.
4. Used vector counters c12 + {0,1,2,3,4,5,6,7} to generate 8 consecutive ChaCha blocks per AVX2 iteration.
5. Added a 512-byte AVX2 fast path inside each chunk, followed by the existing scalar 64-byte fallback and partial-block fallback.
6. Used chunked encrypt-and-MAC: each chunk is encrypted first and then immediately authenticated by Poly1305.
7. Poly1305 is applied once per chunk instead of once per 64-byte block, avoiding excessive ChaCha/Poly1305 interleaving.
8. This avoids a full second pass over the ciphertext while keeping recently produced ciphertext cache-hot for authentication.
9. Kept Poly1305 scalar because it has carry/reduction dependencies and uses unsigned __int128.
10. Added a 64-byte Poly1305 fast path so Poly1305 processes four 16-byte blocks per loop iteration.
11. CHUNK_SIZE is tunable; tested candidates include 4096, 8192, 16384, and 32768 bytes.
12. On Tiger Lake, 16 KiB chunks keep plaintext+ciphertext working data around 32 KiB, fitting within the 48 KiB L1D cache.
13. If using the latest AVX2 transpose version: replaced the temporary ks[16][8] keystream buffer with an AVX2 8x8 transpose.
14. If using the latest AVX2 transpose version: ciphertext is produced with vector XOR and vector stores instead of scalar extraction from the keystream buffer.

NEW
1. Switch from serial 1-block Poly1305 to grouped 4-block processing.
2. Precompute r², r³, r⁴.
3. Compute h = h*r⁴ + m0*r⁴ + m1*r³ + m2*r² + m3*r.
4. This exposes ILP by making several multiplications independent.
5. Uses 5×26-bit limbs and explicit carry reduction.
6. Handles leftover blocks with the normal single-block path.

*/

#include <stdint.h>
#include <stddef.h>
#include <string.h>

#if defined(__GNUC__) || defined(__clang__)
#define FORCE_INLINE static inline __attribute__((always_inline))
#else
#define FORCE_INLINE static inline
#endif

#ifndef CHUNK_SIZE
// #define CHUNK_SIZE 4096
#define CHUNK_SIZE 8192
// #define CHUNK_SIZE 16384
#endif

#if defined(_MSC_VER)
#define ALIGN32 __declspec(align(32))
#else
#define ALIGN32 __attribute__((aligned(32)))
#endif

FORCE_INLINE __m256i rotl32_avx2(__m256i x, int n) {
    return _mm256_or_si256(
        _mm256_slli_epi32(x, n),
        _mm256_srli_epi32(x, 32 - n)
    );
}

#define VQR(a, b, c, d) do { \
    a = _mm256_add_epi32(a, b); \
    d = _mm256_xor_si256(d, a); \
    d = rotl32_avx2(d, 16); \
    c = _mm256_add_epi32(c, d); \
    b = _mm256_xor_si256(b, c); \
    b = rotl32_avx2(b, 12); \
    a = _mm256_add_epi32(a, b); \
    d = _mm256_xor_si256(d, a); \
    d = rotl32_avx2(d, 8); \
    c = _mm256_add_epi32(c, d); \
    b = _mm256_xor_si256(b, c); \
    b = rotl32_avx2(b, 7); \
} while (0)

#define CHACHA_DOUBLE_ROUND_AVX2() do { \
    VQR(x0, x4, x8,  x12); \
    VQR(x1, x5, x9,  x13); \
    VQR(x2, x6, x10, x14); \
    VQR(x3, x7, x11, x15); \
    \
    VQR(x0, x5, x10, x15); \
    VQR(x1, x6, x11, x12); \
    VQR(x2, x7, x8,  x13); \
    VQR(x3, x4, x9,  x14); \
} while (0)

#define CHACHA20_ROUNDS_AVX2() do { \
    CHACHA_DOUBLE_ROUND_AVX2(); \
    CHACHA_DOUBLE_ROUND_AVX2(); \
    CHACHA_DOUBLE_ROUND_AVX2(); \
    CHACHA_DOUBLE_ROUND_AVX2(); \
    CHACHA_DOUBLE_ROUND_AVX2(); \
    CHACHA_DOUBLE_ROUND_AVX2(); \
    CHACHA_DOUBLE_ROUND_AVX2(); \
    CHACHA_DOUBLE_ROUND_AVX2(); \
    CHACHA_DOUBLE_ROUND_AVX2(); \
    CHACHA_DOUBLE_ROUND_AVX2(); \
} while (0)

#define QR(a, b, c, d) do { \
    a += b; d ^= a; d = rotl32(d, 16); \
    c += d; b ^= c; b = rotl32(b, 12); \
    a += b; d ^= a; d = rotl32(d, 8);  \
    c += d; b ^= c; b = rotl32(b, 7);  \
} while (0)

#define CHACHA_DOUBLE_ROUND() do { \
    QR(x0, x4, x8,  x12); \
    QR(x1, x5, x9,  x13); \
    QR(x2, x6, x10, x14); \
    QR(x3, x7, x11, x15); \
    \
    QR(x0, x5, x10, x15); \
    QR(x1, x6, x11, x12); \
    QR(x2, x7, x8,  x13); \
    QR(x3, x4, x9,  x14); \
} while (0)

#define CHACHA20_ROUNDS_SCALAR() do { \
    CHACHA_DOUBLE_ROUND(); \
    CHACHA_DOUBLE_ROUND(); \
    CHACHA_DOUBLE_ROUND(); \
    CHACHA_DOUBLE_ROUND(); \
    CHACHA_DOUBLE_ROUND(); \
    CHACHA_DOUBLE_ROUND(); \
    CHACHA_DOUBLE_ROUND(); \
    CHACHA_DOUBLE_ROUND(); \
    CHACHA_DOUBLE_ROUND(); \
    CHACHA_DOUBLE_ROUND(); \
} while (0)

#define TRANSPOSE8_EPI32(r0, r1, r2, r3, r4, r5, r6, r7, o0, o1, o2, o3, o4, o5, o6, o7) do { \
    __m256i t0 = _mm256_unpacklo_epi32((r0), (r1)); \
    __m256i t1 = _mm256_unpackhi_epi32((r0), (r1)); \
    __m256i t2 = _mm256_unpacklo_epi32((r2), (r3)); \
    __m256i t3 = _mm256_unpackhi_epi32((r2), (r3)); \
    __m256i t4 = _mm256_unpacklo_epi32((r4), (r5)); \
    __m256i t5 = _mm256_unpackhi_epi32((r4), (r5)); \
    __m256i t6 = _mm256_unpacklo_epi32((r6), (r7)); \
    __m256i t7 = _mm256_unpackhi_epi32((r6), (r7)); \
    \
    __m256i u0 = _mm256_unpacklo_epi64(t0, t2); \
    __m256i u1 = _mm256_unpackhi_epi64(t0, t2); \
    __m256i u2 = _mm256_unpacklo_epi64(t1, t3); \
    __m256i u3 = _mm256_unpackhi_epi64(t1, t3); \
    __m256i u4 = _mm256_unpacklo_epi64(t4, t6); \
    __m256i u5 = _mm256_unpackhi_epi64(t4, t6); \
    __m256i u6 = _mm256_unpacklo_epi64(t5, t7); \
    __m256i u7 = _mm256_unpackhi_epi64(t5, t7); \
    \
    (o0) = _mm256_permute2x128_si256(u0, u4, 0x20); \
    (o4) = _mm256_permute2x128_si256(u0, u4, 0x31); \
    (o1) = _mm256_permute2x128_si256(u1, u5, 0x20); \
    (o5) = _mm256_permute2x128_si256(u1, u5, 0x31); \
    (o2) = _mm256_permute2x128_si256(u2, u6, 0x20); \
    (o6) = _mm256_permute2x128_si256(u2, u6, 0x31); \
    (o3) = _mm256_permute2x128_si256(u3, u7, 0x20); \
    (o7) = _mm256_permute2x128_si256(u3, u7, 0x31); \
} while (0)

FORCE_INLINE uint32_t rotl32(uint32_t x, int n) {
    return (x << n) | (x >> (32 - n));
}

FORCE_INLINE uint32_t load32_le(const uint8_t *p) {
    uint32_t x;
    memcpy(&x, p, sizeof(x));
    return x;
}

FORCE_INLINE void store32_le(uint8_t *p, uint32_t x) {
    memcpy(p, &x, sizeof(x));
}

FORCE_INLINE void store64_le(uint8_t *p, uint64_t x) {
    memcpy(p, &x, sizeof(x));
}

typedef struct {
    uint32_t r0, r1, r2, r3, r4;
    uint32_t s1, s2, s3, s4;

    uint32_t h0, h1, h2, h3, h4;

    uint32_t pad0, pad1, pad2, pad3;

    /*
        Precomputed powers for experimental 4-block Poly1305:
        rp1 = r
        rp2 = r^2
        rp3 = r^3
        rp4 = r^4
    */
    uint32_t rp1[5];
    uint32_t rp2[5];
    uint32_t rp3[5];
    uint32_t rp4[5];
} poly1305_5x26_state;

FORCE_INLINE uint32_t load32_le_u32(const uint8_t *p) {
    uint32_t x;
    memcpy(&x, p, sizeof(x));
    return x;
}

FORCE_INLINE void poly1305_5x26_block_to_limbs(
    uint32_t m[5],
    const uint8_t block[16]
) {
    const uint32_t t0 = load32_le(block +  0);
    const uint32_t t1 = load32_le(block +  4);
    const uint32_t t2 = load32_le(block +  8);
    const uint32_t t3 = load32_le(block + 12);

    m[0] =  t0                         & 0x3ffffff;
    m[1] = ((t0 >> 26) | (t1 <<  6))   & 0x3ffffff;
    m[2] = ((t1 >> 20) | (t2 << 12))   & 0x3ffffff;
    m[3] = ((t2 >> 14) | (t3 << 18))   & 0x3ffffff;
    m[4] =  (t3 >> 8) | (1U << 24);
}

FORCE_INLINE void poly1305_5x26_carry_reduce_u64(
    uint64_t d0,
    uint64_t d1,
    uint64_t d2,
    uint64_t d3,
    uint64_t d4,
    uint32_t out[5]
) {
    uint32_t c;

    c = (uint32_t)(d0 >> 26);
    out[0] = (uint32_t)d0 & 0x3ffffff;
    d1 += c;

    c = (uint32_t)(d1 >> 26);
    out[1] = (uint32_t)d1 & 0x3ffffff;
    d2 += c;

    c = (uint32_t)(d2 >> 26);
    out[2] = (uint32_t)d2 & 0x3ffffff;
    d3 += c;

    c = (uint32_t)(d3 >> 26);
    out[3] = (uint32_t)d3 & 0x3ffffff;
    d4 += c;

    c = (uint32_t)(d4 >> 26);
    out[4] = (uint32_t)d4 & 0x3ffffff;
    out[0] += c * 5;

    c = out[0] >> 26;
    out[0] &= 0x3ffffff;
    out[1] += c;

    c = out[1] >> 26;
    out[1] &= 0x3ffffff;
    out[2] += c;

    c = out[2] >> 26;
    out[2] &= 0x3ffffff;
    out[3] += c;

    c = out[3] >> 26;
    out[3] &= 0x3ffffff;
    out[4] += c;

    c = out[4] >> 26;
    out[4] &= 0x3ffffff;
    out[0] += c * 5;

    c = out[0] >> 26;
    out[0] &= 0x3ffffff;
    out[1] += c;
}

FORCE_INLINE void poly1305_5x26_add5_reduce(
    uint32_t out[5],
    const uint32_t a[5],
    const uint32_t b[5],
    const uint32_t c[5],
    const uint32_t d[5],
    const uint32_t e[5]
) {
    uint64_t d0 = (uint64_t)a[0] + b[0] + c[0] + d[0] + e[0];
    uint64_t d1 = (uint64_t)a[1] + b[1] + c[1] + d[1] + e[1];
    uint64_t d2 = (uint64_t)a[2] + b[2] + c[2] + d[2] + e[2];
    uint64_t d3 = (uint64_t)a[3] + b[3] + c[3] + d[3] + e[3];
    uint64_t d4 = (uint64_t)a[4] + b[4] + c[4] + d[4] + e[4];

    poly1305_5x26_carry_reduce_u64(d0, d1, d2, d3, d4, out);
}

FORCE_INLINE void poly1305_5x26_mul_limbs(
    uint32_t out[5],
    const uint32_t a[5],
    const uint32_t b[5]
) {
    const uint64_t b0 = b[0];
    const uint64_t b1 = b[1];
    const uint64_t b2 = b[2];
    const uint64_t b3 = b[3];
    const uint64_t b4 = b[4];

    const uint64_t b1_5 = b1 * 5;
    const uint64_t b2_5 = b2 * 5;
    const uint64_t b3_5 = b3 * 5;
    const uint64_t b4_5 = b4 * 5;

    uint64_t d0 =
        ((uint64_t)a[0] * b0) +
        ((uint64_t)a[1] * b4_5) +
        ((uint64_t)a[2] * b3_5) +
        ((uint64_t)a[3] * b2_5) +
        ((uint64_t)a[4] * b1_5);

    uint64_t d1 =
        ((uint64_t)a[0] * b1) +
        ((uint64_t)a[1] * b0) +
        ((uint64_t)a[2] * b4_5) +
        ((uint64_t)a[3] * b3_5) +
        ((uint64_t)a[4] * b2_5);

    uint64_t d2 =
        ((uint64_t)a[0] * b2) +
        ((uint64_t)a[1] * b1) +
        ((uint64_t)a[2] * b0) +
        ((uint64_t)a[3] * b4_5) +
        ((uint64_t)a[4] * b3_5);

    uint64_t d3 =
        ((uint64_t)a[0] * b3) +
        ((uint64_t)a[1] * b2) +
        ((uint64_t)a[2] * b1) +
        ((uint64_t)a[3] * b0) +
        ((uint64_t)a[4] * b4_5);

    uint64_t d4 =
        ((uint64_t)a[0] * b4) +
        ((uint64_t)a[1] * b3) +
        ((uint64_t)a[2] * b2) +
        ((uint64_t)a[3] * b1) +
        ((uint64_t)a[4] * b0);

    poly1305_5x26_carry_reduce_u64(d0, d1, d2, d3, d4, out);
}

FORCE_INLINE void poly1305_5x26_process_4blocks(
    poly1305_5x26_state *st,
    const uint8_t *data
) {
    uint32_t h[5] = {
        st->h0, st->h1, st->h2, st->h3, st->h4
    };

    uint32_t m0[5], m1[5], m2[5], m3[5];

    uint32_t hr4[5];
    uint32_t m0r4[5];
    uint32_t m1r3[5];
    uint32_t m2r2[5];
    uint32_t m3r1[5];
    uint32_t res[5];

    /*
        Four Poly1305 steps:
            h = (((h + m0)r + m1)r + m2)r + m3)r

        Rewritten as:
            h = h*r^4 + m0*r^4 + m1*r^3 + m2*r^2 + m3*r
    */
    poly1305_5x26_block_to_limbs(m0, data +  0);
    poly1305_5x26_block_to_limbs(m1, data + 16);
    poly1305_5x26_block_to_limbs(m2, data + 32);
    poly1305_5x26_block_to_limbs(m3, data + 48);

    poly1305_5x26_mul_limbs(hr4,  h,  st->rp4);
    poly1305_5x26_mul_limbs(m0r4, m0, st->rp4);
    poly1305_5x26_mul_limbs(m1r3, m1, st->rp3);
    poly1305_5x26_mul_limbs(m2r2, m2, st->rp2);
    poly1305_5x26_mul_limbs(m3r1, m3, st->rp1);

    poly1305_5x26_add5_reduce(
        res,
        hr4,
        m0r4,
        m1r3,
        m2r2,
        m3r1
    );

    st->h0 = res[0];
    st->h1 = res[1];
    st->h2 = res[2];
    st->h3 = res[3];
    st->h4 = res[4];
}

FORCE_INLINE void poly1305_5x26_block(poly1305_5x26_state *st, const uint8_t block[16]) {
    const uint32_t t0 = load32_le_u32(block +  0);
    const uint32_t t1 = load32_le_u32(block +  4);
    const uint32_t t2 = load32_le_u32(block +  8);
    const uint32_t t3 = load32_le_u32(block + 12);

    uint32_t h0 = st->h0;
    uint32_t h1 = st->h1;
    uint32_t h2 = st->h2;
    uint32_t h3 = st->h3;
    uint32_t h4 = st->h4;

    const uint32_t r0 = st->r0;
    const uint32_t r1 = st->r1;
    const uint32_t r2 = st->r2;
    const uint32_t r3 = st->r3;
    const uint32_t r4 = st->r4;

    const uint32_t s1 = st->s1;
    const uint32_t s2 = st->s2;
    const uint32_t s3 = st->s3;
    const uint32_t s4 = st->s4;

    h0 +=  t0                    & 0x3ffffff;
    h1 += ((t0 >> 26) | (t1 << 6))  & 0x3ffffff;
    h2 += ((t1 >> 20) | (t2 << 12)) & 0x3ffffff;
    h3 += ((t2 >> 14) | (t3 << 18)) & 0x3ffffff;
    h4 +=  (t3 >> 8) | (1U << 24);

    uint64_t d0 = ((uint64_t)h0 * r0) + ((uint64_t)h1 * s4) + ((uint64_t)h2 * s3) + ((uint64_t)h3 * s2) + ((uint64_t)h4 * s1);
    uint64_t d1 = ((uint64_t)h0 * r1) + ((uint64_t)h1 * r0) + ((uint64_t)h2 * s4) + ((uint64_t)h3 * s3) + ((uint64_t)h4 * s2);
    uint64_t d2 = ((uint64_t)h0 * r2) + ((uint64_t)h1 * r1) + ((uint64_t)h2 * r0) + ((uint64_t)h3 * s4) + ((uint64_t)h4 * s3);
    uint64_t d3 = ((uint64_t)h0 * r3) + ((uint64_t)h1 * r2) + ((uint64_t)h2 * r1) + ((uint64_t)h3 * r0) + ((uint64_t)h4 * s4);
    uint64_t d4 = ((uint64_t)h0 * r4) + ((uint64_t)h1 * r3) + ((uint64_t)h2 * r2) + ((uint64_t)h3 * r1) + ((uint64_t)h4 * r0);

    uint32_t c;

    c = (uint32_t)(d0 >> 26);
    h0 = (uint32_t)d0 & 0x3ffffff;
    d1 += c;

    c = (uint32_t)(d1 >> 26);
    h1 = (uint32_t)d1 & 0x3ffffff;
    d2 += c;

    c = (uint32_t)(d2 >> 26);
    h2 = (uint32_t)d2 & 0x3ffffff;
    d3 += c;

    c = (uint32_t)(d3 >> 26);
    h3 = (uint32_t)d3 & 0x3ffffff;
    d4 += c;

    c = (uint32_t)(d4 >> 26);
    h4 = (uint32_t)d4 & 0x3ffffff;
    h0 += c * 5;

    c = h0 >> 26;
    h0 &= 0x3ffffff;
    h1 += c;

    st->h0 = h0;
    st->h1 = h1;
    st->h2 = h2;
    st->h3 = h3;
    st->h4 = h4;
}

FORCE_INLINE void poly1305_5x26_init(poly1305_5x26_state *st, const uint8_t key[32]) {
    uint32_t t0 = load32_le_u32(key +  0);
    uint32_t t1 = load32_le_u32(key +  4);
    uint32_t t2 = load32_le_u32(key +  8);
    uint32_t t3 = load32_le_u32(key + 12);

    st->r0 =  t0                    & 0x3ffffff;
    st->r1 = ((t0 >> 26) | (t1 << 6))  & 0x3ffff03;
    st->r2 = ((t1 >> 20) | (t2 << 12)) & 0x3ffc0ff;
    st->r3 = ((t2 >> 14) | (t3 << 18)) & 0x3f03fff;
    st->r4 =  (t3 >> 8)                & 0x00fffff;

    st->s1 = st->r1 * 5;
    st->s2 = st->r2 * 5;
    st->s3 = st->r3 * 5;
    st->s4 = st->r4 * 5;

    st->h0 = 0;
    st->h1 = 0;
    st->h2 = 0;
    st->h3 = 0;
    st->h4 = 0;

    st->pad0 = load32_le_u32(key + 16);
    st->pad1 = load32_le_u32(key + 20);
    st->pad2 = load32_le_u32(key + 24);
    st->pad3 = load32_le_u32(key + 28);

    st->rp1[0] = st->r0;
    st->rp1[1] = st->r1;
    st->rp1[2] = st->r2;
    st->rp1[3] = st->r3;
    st->rp1[4] = st->r4;

    poly1305_5x26_mul_limbs(st->rp2, st->rp1, st->rp1);
    poly1305_5x26_mul_limbs(st->rp3, st->rp2, st->rp1);
    poly1305_5x26_mul_limbs(st->rp4, st->rp3, st->rp1);
}

FORCE_INLINE void poly1305_5x26_process_bytes(
    poly1305_5x26_state *st,
    const uint8_t *data,
    uint64_t len
) {
    uint64_t i = 0;

    /*
        Experimental true 4-block Poly1305 path.
        Processes 64 bytes using r, r², r³, r⁴.
    */
    for (; i + 64 <= len; i += 64) {
        poly1305_5x26_process_4blocks(st, data + i);
    }

    /*
        Remaining complete 16-byte blocks use the known-good single-block path.
    */
    for (; i + 16 <= len; i += 16) {
        poly1305_5x26_block(st, data + i);
    }

    /*
        Final partial block.
        For AEAD, padding is zero-filled and the block routine adds the implicit hibit.
    */
    if (i < len) {
        uint8_t block[16] = {0};
        memcpy(block, data + i, len - i);
        poly1305_5x26_block(st, block);
    }
}

FORCE_INLINE void poly1305_5x26_finish(poly1305_5x26_state *st, uint8_t tag[16]) {
    uint32_t h0 = st->h0;
    uint32_t h1 = st->h1;
    uint32_t h2 = st->h2;
    uint32_t h3 = st->h3;
    uint32_t h4 = st->h4;

    uint32_t c;

    /*
        Fully carry h into canonical-ish 26-bit limbs.
    */
    c = h1 >> 26;
    h1 &= 0x3ffffff;
    h2 += c;

    c = h2 >> 26;
    h2 &= 0x3ffffff;
    h3 += c;

    c = h3 >> 26;
    h3 &= 0x3ffffff;
    h4 += c;

    c = h4 >> 26;
    h4 &= 0x3ffffff;
    h0 += c * 5;

    c = h0 >> 26;
    h0 &= 0x3ffffff;
    h1 += c;

    /*
        Compute h + 5 and conditionally select it if h >= p.
    */
    uint32_t g0 = h0 + 5;
    c = g0 >> 26;
    g0 &= 0x3ffffff;

    uint32_t g1 = h1 + c;
    c = g1 >> 26;
    g1 &= 0x3ffffff;

    uint32_t g2 = h2 + c;
    c = g2 >> 26;
    g2 &= 0x3ffffff;

    uint32_t g3 = h3 + c;
    c = g3 >> 26;
    g3 &= 0x3ffffff;

    uint32_t g4 = h4 + c - (1U << 26);

    /*
        If g4 underflowed, keep h.
        Otherwise use g = h - p.
    */
    uint32_t mask = (g4 >> 31) - 1;
    uint32_t nmask = ~mask;

    h0 = (h0 & nmask) | (g0 & mask);
    h1 = (h1 & nmask) | (g1 & mask);
    h2 = (h2 & nmask) | (g2 & mask);
    h3 = (h3 & nmask) | (g3 & mask);
    h4 = (h4 & nmask) | (g4 & mask);

    /*
        Pack 5x26 limbs into 4x32 words.
        IMPORTANT:
        Each packed word must be truncated to 32 bits before carry propagation.
        Do not let high bits of h1/h2/h3 leak into f0/f1/f2.
    */
    uint64_t f0 = (uint32_t)(h0 | (h1 << 26));
    uint64_t f1 = (uint32_t)((h1 >> 6) | (h2 << 20));
    uint64_t f2 = (uint32_t)((h2 >> 12) | (h3 << 14));
    uint64_t f3 = (uint32_t)((h3 >> 18) | (h4 << 8));

    /*
        Add s/pad modulo 2^128.
    */
    f0 += st->pad0;
    store32_le(tag + 0, (uint32_t)f0);

    f1 += st->pad1 + (f0 >> 32);
    store32_le(tag + 4, (uint32_t)f1);

    f2 += st->pad2 + (f1 >> 32);
    store32_le(tag + 8, (uint32_t)f2);

    f3 += st->pad3 + (f2 >> 32);
    store32_le(tag + 12, (uint32_t)f3);
}

static inline void chacha20_block_scalar_fast(
    uint8_t * restrict out,
    const uint8_t * restrict in,

    const uint32_t c0,
    const uint32_t c1,
    const uint32_t c2,
    const uint32_t c3,
    const uint32_t c4,
    const uint32_t c5,
    const uint32_t c6,
    const uint32_t c7,
    const uint32_t c8,
    const uint32_t c9,
    const uint32_t c10,
    const uint32_t c11,
    const uint32_t c12,
    const uint32_t c13,
    const uint32_t c14,
    const uint32_t c15
) {
    uint32_t x0  = c0;
    uint32_t x1  = c1;
    uint32_t x2  = c2;
    uint32_t x3  = c3;
    uint32_t x4  = c4;
    uint32_t x5  = c5;
    uint32_t x6  = c6;
    uint32_t x7  = c7;
    uint32_t x8  = c8;
    uint32_t x9  = c9;
    uint32_t x10 = c10;
    uint32_t x11 = c11;
    uint32_t x12 = c12;
    uint32_t x13 = c13;
    uint32_t x14 = c14;
    uint32_t x15 = c15;

    CHACHA20_ROUNDS_SCALAR();

    store32_le(out +  0, (x0  + c0)  ^ load32_le(in +  0));
    store32_le(out +  4, (x1  + c1)  ^ load32_le(in +  4));
    store32_le(out +  8, (x2  + c2)  ^ load32_le(in +  8));
    store32_le(out + 12, (x3  + c3)  ^ load32_le(in + 12));

    store32_le(out + 16, (x4  + c4)  ^ load32_le(in + 16));
    store32_le(out + 20, (x5  + c5)  ^ load32_le(in + 20));
    store32_le(out + 24, (x6  + c6)  ^ load32_le(in + 24));
    store32_le(out + 28, (x7  + c7)  ^ load32_le(in + 28));

    store32_le(out + 32, (x8  + c8)  ^ load32_le(in + 32));
    store32_le(out + 36, (x9  + c9)  ^ load32_le(in + 36));
    store32_le(out + 40, (x10 + c10) ^ load32_le(in + 40));
    store32_le(out + 44, (x11 + c11) ^ load32_le(in + 44));

    store32_le(out + 48, (x12 + c12) ^ load32_le(in + 48));
    store32_le(out + 52, (x13 + c13) ^ load32_le(in + 52));
    store32_le(out + 56, (x14 + c14) ^ load32_le(in + 56));
    store32_le(out + 60, (x15 + c15) ^ load32_le(in + 60));
}

static inline void chacha20_keystream_block_scalar(
    uint8_t * restrict out,

    const uint32_t c0,
    const uint32_t c1,
    const uint32_t c2,
    const uint32_t c3,
    const uint32_t c4,
    const uint32_t c5,
    const uint32_t c6,
    const uint32_t c7,
    const uint32_t c8,
    const uint32_t c9,
    const uint32_t c10,
    const uint32_t c11,
    const uint32_t c12,
    const uint32_t c13,
    const uint32_t c14,
    const uint32_t c15
) {
    uint32_t x0  = c0;
    uint32_t x1  = c1;
    uint32_t x2  = c2;
    uint32_t x3  = c3;
    uint32_t x4  = c4;
    uint32_t x5  = c5;
    uint32_t x6  = c6;
    uint32_t x7  = c7;
    uint32_t x8  = c8;
    uint32_t x9  = c9;
    uint32_t x10 = c10;
    uint32_t x11 = c11;
    uint32_t x12 = c12;
    uint32_t x13 = c13;
    uint32_t x14 = c14;
    uint32_t x15 = c15;

    CHACHA20_ROUNDS_SCALAR();

    store32_le(out +  0, x0  + c0);
    store32_le(out +  4, x1  + c1);
    store32_le(out +  8, x2  + c2);
    store32_le(out + 12, x3  + c3);

    store32_le(out + 16, x4  + c4);
    store32_le(out + 20, x5  + c5);
    store32_le(out + 24, x6  + c6);
    store32_le(out + 28, x7  + c7);

    store32_le(out + 32, x8  + c8);
    store32_le(out + 36, x9  + c9);
    store32_le(out + 40, x10 + c10);
    store32_le(out + 44, x11 + c11);

    store32_le(out + 48, x12 + c12);
    store32_le(out + 52, x13 + c13);
    store32_le(out + 56, x14 + c14);
    store32_le(out + 60, x15 + c15);
}

static inline void chacha20_blocks8_avx2(
    uint8_t * restrict out,
    const uint8_t * restrict in,

    const uint32_t c0,
    const uint32_t c1,
    const uint32_t c2,
    const uint32_t c3,
    const uint32_t c4,
    const uint32_t c5,
    const uint32_t c6,
    const uint32_t c7,
    const uint32_t c8,
    const uint32_t c9,
    const uint32_t c10,
    const uint32_t c11,
    const uint32_t c12,
    const uint32_t c13,
    const uint32_t c14,
    const uint32_t c15
) {
    const __m256i c0v  = _mm256_set1_epi32((int)c0);
    const __m256i c1v  = _mm256_set1_epi32((int)c1);
    const __m256i c2v  = _mm256_set1_epi32((int)c2);
    const __m256i c3v  = _mm256_set1_epi32((int)c3);
    const __m256i c4v  = _mm256_set1_epi32((int)c4);
    const __m256i c5v  = _mm256_set1_epi32((int)c5);
    const __m256i c6v  = _mm256_set1_epi32((int)c6);
    const __m256i c7v  = _mm256_set1_epi32((int)c7);
    const __m256i c8v  = _mm256_set1_epi32((int)c8);
    const __m256i c9v  = _mm256_set1_epi32((int)c9);
    const __m256i c10v = _mm256_set1_epi32((int)c10);
    const __m256i c11v = _mm256_set1_epi32((int)c11);
    const __m256i c13v = _mm256_set1_epi32((int)c13);
    const __m256i c14v = _mm256_set1_epi32((int)c14);
    const __m256i c15v = _mm256_set1_epi32((int)c15);

    const __m256i ctr = _mm256_add_epi32(
        _mm256_set1_epi32((int)c12),
        _mm256_setr_epi32(0, 1, 2, 3, 4, 5, 6, 7)
    );

    __m256i x0  = c0v;
    __m256i x1  = c1v;
    __m256i x2  = c2v;
    __m256i x3  = c3v;
    __m256i x4  = c4v;
    __m256i x5  = c5v;
    __m256i x6  = c6v;
    __m256i x7  = c7v;
    __m256i x8  = c8v;
    __m256i x9  = c9v;
    __m256i x10 = c10v;
    __m256i x11 = c11v;
    __m256i x12 = ctr;
    __m256i x13 = c13v;
    __m256i x14 = c14v;
    __m256i x15 = c15v;

    CHACHA20_ROUNDS_AVX2();

    x0  = _mm256_add_epi32(x0,  c0v);
    x1  = _mm256_add_epi32(x1,  c1v);
    x2  = _mm256_add_epi32(x2,  c2v);
    x3  = _mm256_add_epi32(x3,  c3v);
    x4  = _mm256_add_epi32(x4,  c4v);
    x5  = _mm256_add_epi32(x5,  c5v);
    x6  = _mm256_add_epi32(x6,  c6v);
    x7  = _mm256_add_epi32(x7,  c7v);
    x8  = _mm256_add_epi32(x8,  c8v);
    x9  = _mm256_add_epi32(x9,  c9v);
    x10 = _mm256_add_epi32(x10, c10v);
    x11 = _mm256_add_epi32(x11, c11v);
    x12 = _mm256_add_epi32(x12, ctr);
    x13 = _mm256_add_epi32(x13, c13v);
    x14 = _mm256_add_epi32(x14, c14v);
    x15 = _mm256_add_epi32(x15, c15v);

    /*
        Convert from:
            x0 = word0 of blocks 0..7
            x1 = word1 of blocks 0..7
            ...
        into:
            y0 = words 0..7 of block 0
            y1 = words 0..7 of block 1
            ...
            z0 = words 8..15 of block 0
            z1 = words 8..15 of block 1
            ...
    */
    __m256i y0, y1, y2, y3, y4, y5, y6, y7;
    __m256i z0, z1, z2, z3, z4, z5, z6, z7;

    TRANSPOSE8_EPI32(x0, x1, x2, x3, x4, x5, x6, x7,
                     y0, y1, y2, y3, y4, y5, y6, y7);

    TRANSPOSE8_EPI32(x8, x9, x10, x11, x12, x13, x14, x15,
                     z0, z1, z2, z3, z4, z5, z6, z7);

    /*
        XOR keystream with plaintext using AVX2.
        loadu/storeu are safe even if plaintext/out are not 32-byte aligned.
    */
    __m256i p0, p1;

    p0 = _mm256_loadu_si256((const __m256i *)(in +   0));
    p1 = _mm256_loadu_si256((const __m256i *)(in +  32));
    _mm256_storeu_si256((__m256i *)(out +   0), _mm256_xor_si256(p0, y0));
    _mm256_storeu_si256((__m256i *)(out +  32), _mm256_xor_si256(p1, z0));

    p0 = _mm256_loadu_si256((const __m256i *)(in +  64));
    p1 = _mm256_loadu_si256((const __m256i *)(in +  96));
    _mm256_storeu_si256((__m256i *)(out +  64), _mm256_xor_si256(p0, y1));
    _mm256_storeu_si256((__m256i *)(out +  96), _mm256_xor_si256(p1, z1));

    p0 = _mm256_loadu_si256((const __m256i *)(in + 128));
    p1 = _mm256_loadu_si256((const __m256i *)(in + 160));
    _mm256_storeu_si256((__m256i *)(out + 128), _mm256_xor_si256(p0, y2));
    _mm256_storeu_si256((__m256i *)(out + 160), _mm256_xor_si256(p1, z2));

    p0 = _mm256_loadu_si256((const __m256i *)(in + 192));
    p1 = _mm256_loadu_si256((const __m256i *)(in + 224));
    _mm256_storeu_si256((__m256i *)(out + 192), _mm256_xor_si256(p0, y3));
    _mm256_storeu_si256((__m256i *)(out + 224), _mm256_xor_si256(p1, z3));

    p0 = _mm256_loadu_si256((const __m256i *)(in + 256));
    p1 = _mm256_loadu_si256((const __m256i *)(in + 288));
    _mm256_storeu_si256((__m256i *)(out + 256), _mm256_xor_si256(p0, y4));
    _mm256_storeu_si256((__m256i *)(out + 288), _mm256_xor_si256(p1, z4));

    p0 = _mm256_loadu_si256((const __m256i *)(in + 320));
    p1 = _mm256_loadu_si256((const __m256i *)(in + 352));
    _mm256_storeu_si256((__m256i *)(out + 320), _mm256_xor_si256(p0, y5));
    _mm256_storeu_si256((__m256i *)(out + 352), _mm256_xor_si256(p1, z5));

    p0 = _mm256_loadu_si256((const __m256i *)(in + 384));
    p1 = _mm256_loadu_si256((const __m256i *)(in + 416));
    _mm256_storeu_si256((__m256i *)(out + 384), _mm256_xor_si256(p0, y6));
    _mm256_storeu_si256((__m256i *)(out + 416), _mm256_xor_si256(p1, z6));

    p0 = _mm256_loadu_si256((const __m256i *)(in + 448));
    p1 = _mm256_loadu_si256((const __m256i *)(in + 480));
    _mm256_storeu_si256((__m256i *)(out + 448), _mm256_xor_si256(p0, y7));
    _mm256_storeu_si256((__m256i *)(out + 480), _mm256_xor_si256(p1, z7));
}

FORCE_INLINE void poly1305_process_block_128(unsigned __int128 n, unsigned __int128 *acc0, unsigned __int128 *acc1, const unsigned __int128 pr0,  const unsigned __int128 pr1, const unsigned __int128 mask65, const unsigned __int128 pow63) {
    *acc0 += n & mask65;
    *acc1 += (n >> 65) + pow63;

    *acc1 += *acc0 >> 65;
    *acc0 &= mask65;

    unsigned __int128 p0 = (*acc0) * pr0 + ((*acc1) * pr1) * 5;
    unsigned __int128 p1 = (*acc0) * pr1 + (*acc1) * pr0;

    p1 += p0 >> 65;
    p0 &= mask65;

    p0 += (p1 >> 65) * 5;
    p1 &= mask65;

    *acc1 = p1 + (p0 >> 65);
    *acc0 = p0 & mask65;
}

FORCE_INLINE void poly1305_process_64(
    const uint8_t *data,
    unsigned __int128 *acc0,
    unsigned __int128 *acc1,
    const unsigned __int128 pr0,
    const unsigned __int128 pr1,
    const unsigned __int128 mask65,
    const unsigned __int128 pow63
) {
    unsigned __int128 n0, n1, n2, n3;

    memcpy(&n0, data +  0, 16);
    memcpy(&n1, data + 16, 16);
    memcpy(&n2, data + 32, 16);
    memcpy(&n3, data + 48, 16);

    poly1305_process_block_128(n0, acc0, acc1, pr0, pr1, mask65, pow63);
    poly1305_process_block_128(n1, acc0, acc1, pr0, pr1, mask65, pow63);
    poly1305_process_block_128(n2, acc0, acc1, pr0, pr1, mask65, pow63);
    poly1305_process_block_128(n3, acc0, acc1, pr0, pr1, mask65, pow63);
}

FORCE_INLINE void poly1305_process_bytes(const uint8_t *data, uint64_t len, unsigned __int128 *acc0, unsigned __int128 *acc1, const unsigned __int128 pr0, const unsigned __int128 pr1, const unsigned __int128 mask65, const unsigned __int128 pow63) {
    uint64_t i = 0;

    for (; i + 64 <= len; i += 64) {
        poly1305_process_64(
            data + i,
            acc0, acc1,
            pr0, pr1,
            mask65, pow63
        );
    }

    for (; i + 16 <= len; i += 16) {
        unsigned __int128 n;
        memcpy(&n, data + i, 16);

        poly1305_process_block_128(
            n,
            acc0, acc1,
            pr0, pr1,
            mask65, pow63
        );
    }

    if (i < len) {
        uint8_t block[16] = {0};
        unsigned __int128 n;

        memcpy(block, data + i, len - i);
        memcpy(&n, block, 16);

        poly1305_process_block_128(
            n,
            acc0, acc1,
            pr0, pr1,
            mask65, pow63
        );
    }
}

void chacha20_poly1305_aead_4blocks(const uint8_t * restrict plaintext, const uint8_t key[32],  const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t * restrict out) {
    uint32_t c0  = 0x61707865;
    uint32_t c1  = 0x3320646e;
    uint32_t c2  = 0x79622d32;
    uint32_t c3  = 0x6b206574;

    uint32_t c4  = load32_le(key +  0);
    uint32_t c5  = load32_le(key +  4);
    uint32_t c6  = load32_le(key +  8);
    uint32_t c7  = load32_le(key + 12);
    uint32_t c8  = load32_le(key + 16);
    uint32_t c9  = load32_le(key + 20);
    uint32_t c10 = load32_le(key + 24);
    uint32_t c11 = load32_le(key + 28);

    /*
        Counter 1 is used for encryption.
        Counter 0 is reserved for the Poly1305 one-time key.
    */
    uint32_t c12 = 1;

    uint32_t c13 = load32_le(nonce + 0);
    uint32_t c14 = load32_le(nonce + 4);
    uint32_t c15 = load32_le(nonce + 8);

    /*
        Generate Poly1305 one-time key using ChaCha20 block counter 0.
    */
    uint8_t poly_key_block[64];

    chacha20_keystream_block_scalar(
        poly_key_block,
        c0, c1, c2, c3,
        c4, c5, c6, c7,
        c8, c9, c10, c11,
        0,
        c13, c14, c15
    );


    poly1305_5x26_state poly;
    poly1305_5x26_init(&poly, poly_key_block);

    /*
        Authenticate AAD first.
    */
    if (aad_len > 0) {
        poly1305_5x26_process_bytes(&poly, aad, aad_len);
    }

    /*
        Chunked encryption + authentication.
        Each chunk is encrypted, then immediately authenticated.
        This avoids a second full late pass over the ciphertext.
    */
    uint64_t offset = 0;

    while (offset < ptxt_size) {
        const uint64_t chunk_start = offset;
        const uint64_t remaining   = ptxt_size - offset;
        const uint64_t chunk_len   = remaining > CHUNK_SIZE ? CHUNK_SIZE : remaining;
        const uint64_t chunk_end   = chunk_start + chunk_len;

        /*
            AVX2 fast path inside the chunk:
            8 ChaCha20 blocks = 512 bytes per iteration.
        */
        const uint64_t avx2_end = chunk_start + (chunk_len & ~UINT64_C(511));

        for (; offset < avx2_end; offset += 512) {
            chacha20_blocks8_avx2(
                out + offset,
                plaintext + offset,
                c0, c1, c2, c3,
                c4, c5, c6, c7,
                c8, c9, c10, c11,
                c12,
                c13, c14, c15
            );

            c12 += 8;
        }

        /*
            Scalar fallback for remaining complete 64-byte blocks
            inside the current chunk.
        */
        const uint64_t scalar_end = chunk_start + (chunk_len & ~UINT64_C(63));

        for (; offset < scalar_end; offset += 64) {
            chacha20_block_scalar_fast(
                out + offset,
                plaintext + offset,
                c0, c1, c2, c3,
                c4, c5, c6, c7,
                c8, c9, c10, c11,
                c12,
                c13, c14, c15
            );

            c12++;
        }

        /*
            Partial tail inside the current chunk.
        */
        if (offset < chunk_end) {
            const uint64_t rem = chunk_end - offset;
            uint8_t stream[64];

            chacha20_keystream_block_scalar(
                stream,
                c0, c1, c2, c3,
                c4, c5, c6, c7,
                c8, c9, c10, c11,
                c12,
                c13, c14, c15
            );

            for (uint64_t i = 0; i < rem; ++i) {
                out[offset + i] = plaintext[offset + i] ^ stream[i];
            }

            c12++;
            offset = chunk_end;
        }

        /*
            Authenticate the ciphertext chunk immediately.
            Do NOT authenticate the whole ciphertext again later.
        */
        poly1305_5x26_process_bytes(&poly, out + chunk_start, chunk_len);    
    }

    /*
        Length block: aad_len || ciphertext_len
    */
    uint8_t len_block[16];

    store64_le(len_block + 0, aad_len);
    store64_le(len_block + 8, ptxt_size);

    unsigned __int128 n;
    memcpy(&n, len_block, 16);

    poly1305_5x26_block(&poly, len_block);

    /*
        Final reduction and add s.
    */
    poly1305_5x26_finish(&poly, out + ptxt_size);
}
