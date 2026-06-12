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

NEW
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
*/

#include <stdint.h>
#include <stddef.h>
#include <string.h>

/*
Counting convention for WORK comments:
- Count explicit arithmetic, logic, shifts, and loop increments.
- Do not count loads/stores, memcpy, assignments/copies, comparisons, or implicit address arithmetic.
- Pointer expressions used only for addressing, e.g. out + offset or data + i, are not counted.
- AVX2 __m256i 32-bit operations are counted by logical lanes: 8 scalar operations per vector op.
*/

#if defined(__GNUC__) || defined(__clang__)
#define FORCE_INLINE static inline __attribute__((always_inline))
#else
#define FORCE_INLINE static inline
#endif

#ifndef CHUNK_SIZE
#define CHUNK_SIZE 4096
// #define CHUNK_SIZE 8192
// #define CHUNK_SIZE 16384
#endif

#if defined(_MSC_VER)
#define ALIGN32 __declspec(align(32))
#else
#define ALIGN32 __attribute__((aligned(32)))
#endif

// WORK: 24 = 4*4 + 8
#define QR(a, b, c, d) do { \
    a += b; d ^= a; d = rotl32(d, 16); \
    c += d; b ^= c; b = rotl32(b, 12); \
    a += b; d ^= a; d = rotl32(d, 8);  \
    c += d; b ^= c; b = rotl32(b, 7);  \
} while (0)

// WORK: 192 = 24 * 8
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

// WORK: 192 * 10 = 1920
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

// WORK: 4 IOPs
FORCE_INLINE uint32_t rotl32(uint32_t x, int n) {
    return (x << n) | (x >> (32 - n));
}

// WORK: 0 IOPs
FORCE_INLINE uint32_t load32_le(const uint8_t *p) {
    uint32_t x;
    memcpy(&x, p, sizeof(x));
    return x;
}

// WORK: 0 IOPs
FORCE_INLINE void store32_le(uint8_t *p, uint32_t x) {
    memcpy(p, &x, sizeof(x));
}

// WORK: 0 IOPs
FORCE_INLINE void store64_le(uint8_t *p, uint64_t x) {
    memcpy(p, &x, sizeof(x));
}

// WORK: 1952 = 1920 + 16 * 2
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

// WORK: 1936 = 1920 + 16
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

// WORK: 24 = 3 * 8 lanes
FORCE_INLINE __m256i rotl32_avx2(__m256i x, int n) {
    return _mm256_or_si256(
        _mm256_slli_epi32(x, n),
        _mm256_srli_epi32(x, 32 - n)
    );
}

// WORK: 160 = 20 * 8 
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

// WORK: 1280 = 160 * 8 quarter rounds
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


// WORK: 12800 = 1280 * 10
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

// WORK: 192 = 24 * 8 lanes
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

// WORK: 13448 = 8 + 12800 + 16*8 + 2*192 + 16*8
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

// WORK: 25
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

// WORK: 100 = 4 * 25
FORCE_INLINE void poly1305_process_64(const uint8_t *data, unsigned __int128 *acc0, unsigned __int128 *acc1, const unsigned __int128 pr0, const unsigned __int128 pr1, const unsigned __int128 mask65, const unsigned __int128 pow63) {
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

// WORK:
//   (len / 64) * (100 + 1)
// + ((len % 64) / 16) * (25 + 1)
// + ((len % 16) ? 25 : 0)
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

// POLY_BYTES(len) =
//     (len / 64) * 101
//   + ((len % 64) / 16) * 26
//   + ((len % 16) ? 25 : 0)
//
// CHUNK_WORK(L) =
//     6
//   + (L / 512) * 13450
//   + ((L % 512) / 64) * 1954
//   + ((L % 64) ? (1938 + 2 * (L % 64)) : 0)
//   + POLY_BYTES(L)
//
// WORK:
//     1974
//   + POLY_BYTES(aad_len)
//   + (ptxt_size / CHUNK_SIZE) * CHUNK_WORK(CHUNK_SIZE)
//   + ((ptxt_size % CHUNK_SIZE) ? CHUNK_WORK(ptxt_size % CHUNK_SIZE) : 0)
void chacha20_poly1305_aead_opt_intrinsics(const uint8_t * restrict plaintext, const uint8_t key[32],  const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t * restrict out) {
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

    const uint8_t *poly1305_key = poly_key_block;

    unsigned __int128 r, s;

    memcpy(&r, poly1305_key, 16);
    r &= ((unsigned __int128)0x0ffffffc0ffffffc << 64) | 0x0ffffffc0fffffff;

    memcpy(&s, poly1305_key + 16, 16);

    const unsigned __int128 mask65 = ((((unsigned __int128)1) << 65) - 1);
    const unsigned __int128 pow63  = ((unsigned __int128)1 << 63);

    const unsigned __int128 pr0 = r & mask65;
    const unsigned __int128 pr1 = r >> 65;

    unsigned __int128 acc0 = 0;
    unsigned __int128 acc1 = 0;

    /*
        Authenticate AAD first.
    */
    if (aad_len > 0) {
        poly1305_process_bytes(aad, aad_len, &acc0, &acc1, pr0, pr1, mask65, pow63);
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
        poly1305_process_bytes(out + chunk_start, chunk_len, &acc0, &acc1, pr0, pr1, mask65, pow63);
    }

    /*
        Length block: aad_len || ciphertext_len
    */
    uint8_t len_block[16];

    store64_le(len_block + 0, aad_len);
    store64_le(len_block + 8, ptxt_size);

    unsigned __int128 n;
    memcpy(&n, len_block, 16);

    poly1305_process_block_128(
        n,
        &acc0, &acc1,
        pr0, pr1,
        mask65, pow63
    );

    /*
        Final reduction and add s.
    */
    unsigned __int128 h_lo = acc0 | (acc1 << 65);
    unsigned __int128 t = h_lo + 5;

    if ((acc1 >> 63) == 3 && t < h_lo) {
        h_lo = t;
    }

    h_lo += s;

    /*
        Append 16-byte authentication tag after ciphertext.
    */
    memcpy(out + ptxt_size, &h_lo, 16);
}
