#include "chacha20.h"
#include <immintrin.h>
#include <stdalign.h>

// precompute the first block

void chacha20_aligned8(const uint8_t * restrict plaintext, const uint8_t key[restrict 32], const uint8_t nonce[restrict 12], size_t ptxt_size, uint8_t * restrict out) {
    plaintext = (const uint8_t *)__builtin_assume_aligned(plaintext, 32);
    out = (uint8_t *)__builtin_assume_aligned(out, 32);
    key = (const uint8_t *)__builtin_assume_aligned(key, alignof(uint32_t));
    nonce = (const uint8_t *)__builtin_assume_aligned(nonce, alignof(uint32_t));

    const uint32_t * restrict k = (const uint32_t *)key;
    const uint32_t * restrict n = (const uint32_t *)nonce;
    __m256i * restrict curr_out = (__m256i *)out;
    const __m256i * restrict curr_txt = (const __m256i *)plaintext;
    const size_t padded_size = (ptxt_size + 31) & ~(size_t)31;

    const __m256i x0_base = _mm256_set1_epi32(0x61707865);
    const __m256i x1_base = _mm256_set1_epi32(0x3320646e);
    const __m256i x2_base = _mm256_set1_epi32(0x79622d32);
    const __m256i x3_base = _mm256_set1_epi32(0x6b206574);
    const __m256i x4_base = _mm256_set1_epi32(k[0]);
    const __m256i x5_base = _mm256_set1_epi32(k[1]);
    const __m256i x6_base = _mm256_set1_epi32(k[2]);
    const __m256i x7_base = _mm256_set1_epi32(k[3]);
    const __m256i x8_base = _mm256_set1_epi32(k[4]);
    const __m256i x9_base = _mm256_set1_epi32(k[5]);
    const __m256i x10_base = _mm256_set1_epi32(k[6]);
    const __m256i x11_base = _mm256_set1_epi32(k[7]);
    __m256i x12_base = _mm256_setr_epi32(1, 2, 3, 4, 5, 6, 7, 8);
    const __m256i x13_base = _mm256_set1_epi32(n[0]);
    const __m256i x14_base = _mm256_set1_epi32(n[1]);
    const __m256i x15_base = _mm256_set1_epi32(n[2]);

    const __m256i x0_first_add = _mm256_add_epi32(x0_base, x4_base);
    const __m256i x1_first_add = _mm256_add_epi32(x1_base, x5_base);
    const __m256i x2_first_add = _mm256_add_epi32(x2_base, x6_base);
    const __m256i x3_first_add = _mm256_add_epi32(x3_base, x7_base);

    const __m256i add_eight = _mm256_set1_epi32(8);
    const __m256i rot16 = _mm256_setr_epi8(
        2, 3, 0, 1, 6, 7, 4, 5, 10, 11, 8, 9, 14, 15, 12, 13,
        2, 3, 0, 1, 6, 7, 4, 5, 10, 11, 8, 9, 14, 15, 12, 13
    );
    const __m256i rot8 = _mm256_setr_epi8(
        3, 0, 1, 2, 7, 4, 5, 6, 11, 8, 9, 10, 15, 12, 13, 14,
        3, 0, 1, 2, 7, 4, 5, 6, 11, 8, 9, 10, 15, 12, 13, 14
    );
    const size_t full_size = padded_size & ~(size_t)511;
    size_t i = 0;

    __m256i x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15;
    for (; i < full_size; i += 512, curr_out += 16, curr_txt += 16) {

        x0 = x0_first_add, x1 = x1_first_add, x2 = x2_first_add, x3 = x3_first_add;
        x4 = x4_base, x5 = x5_base, x6 = x6_base, x7 = x7_base;
        x8 = x8_base, x9 = x9_base, x10 = x10_base, x11 = x11_base;
        x12 = x12_base, x13 = x13_base, x14 = x14_base, x15 = x15_base;

        {
            x12 = _mm256_xor_si256(x12, x0);
            x12 = _mm256_shuffle_epi8(x12, rot16);
            x8 = _mm256_add_epi32(x8, x12);
            x4 = _mm256_xor_si256(x4, x8);
            x4 = _mm256_or_si256(_mm256_slli_epi32(x4, 12), _mm256_srli_epi32(x4, 20));
            x0 = _mm256_add_epi32(x0, x4);
            x12 = _mm256_xor_si256(x12, x0);
            x12 = _mm256_shuffle_epi8(x12, rot8);
            x8 = _mm256_add_epi32(x8, x12);
            x4 = _mm256_xor_si256(x4, x8);
            x4 = _mm256_or_si256(_mm256_slli_epi32(x4, 7), _mm256_srli_epi32(x4, 25));

            x13 = _mm256_xor_si256(x13, x1);
            x13 = _mm256_shuffle_epi8(x13, rot16);
            x9 = _mm256_add_epi32(x9, x13);
            x5 = _mm256_xor_si256(x5, x9);
            x5 = _mm256_or_si256(_mm256_slli_epi32(x5, 12), _mm256_srli_epi32(x5, 20));
            x1 = _mm256_add_epi32(x1, x5);
            x13 = _mm256_xor_si256(x13, x1);
            x13 = _mm256_shuffle_epi8(x13, rot8);
            x9 = _mm256_add_epi32(x9, x13);
            x5 = _mm256_xor_si256(x5, x9);
            x5 = _mm256_or_si256(_mm256_slli_epi32(x5, 7), _mm256_srli_epi32(x5, 25));

            x14 = _mm256_xor_si256(x14, x2);
            x14 = _mm256_shuffle_epi8(x14, rot16);
            x10 = _mm256_add_epi32(x10, x14);
            x6 = _mm256_xor_si256(x6, x10);
            x6 = _mm256_or_si256(_mm256_slli_epi32(x6, 12), _mm256_srli_epi32(x6, 20));
            x2 = _mm256_add_epi32(x2, x6);
            x14 = _mm256_xor_si256(x14, x2);
            x14 = _mm256_shuffle_epi8(x14, rot8);
            x10 = _mm256_add_epi32(x10, x14);
            x6 = _mm256_xor_si256(x6, x10);
            x6 = _mm256_or_si256(_mm256_slli_epi32(x6, 7), _mm256_srli_epi32(x6, 25));

            x15 = _mm256_xor_si256(x15, x3);
            x15 = _mm256_shuffle_epi8(x15, rot16);
            x11 = _mm256_add_epi32(x11, x15);
            x7 = _mm256_xor_si256(x7, x11);
            x7 = _mm256_or_si256(_mm256_slli_epi32(x7, 12), _mm256_srli_epi32(x7, 20));
            x3 = _mm256_add_epi32(x3, x7);
            x15 = _mm256_xor_si256(x15, x3);
            x15 = _mm256_shuffle_epi8(x15, rot8);
            x11 = _mm256_add_epi32(x11, x15);
            x7 = _mm256_xor_si256(x7, x11);
            x7 = _mm256_or_si256(_mm256_slli_epi32(x7, 7), _mm256_srli_epi32(x7, 25));

            x0 = _mm256_add_epi32(x0, x5);
            x15 = _mm256_xor_si256(x15, x0);
            x15 = _mm256_shuffle_epi8(x15, rot16);
            x10 = _mm256_add_epi32(x10, x15);
            x5 = _mm256_xor_si256(x5, x10);
            x5 = _mm256_or_si256(_mm256_slli_epi32(x5, 12), _mm256_srli_epi32(x5, 20));
            x0 = _mm256_add_epi32(x0, x5);
            x15 = _mm256_xor_si256(x15, x0);
            x15 = _mm256_shuffle_epi8(x15, rot8);
            x10 = _mm256_add_epi32(x10, x15);
            x5 = _mm256_xor_si256(x5, x10);
            x5 = _mm256_or_si256(_mm256_slli_epi32(x5, 7), _mm256_srli_epi32(x5, 25));

            x1 = _mm256_add_epi32(x1, x6);
            x12 = _mm256_xor_si256(x12, x1);
            x12 = _mm256_shuffle_epi8(x12, rot16);
            x11 = _mm256_add_epi32(x11, x12);
            x6 = _mm256_xor_si256(x6, x11);
            x6 = _mm256_or_si256(_mm256_slli_epi32(x6, 12), _mm256_srli_epi32(x6, 20));
            x1 = _mm256_add_epi32(x1, x6);
            x12 = _mm256_xor_si256(x12, x1);
            x12 = _mm256_shuffle_epi8(x12, rot8);
            x11 = _mm256_add_epi32(x11, x12);
            x6 = _mm256_xor_si256(x6, x11);
            x6 = _mm256_or_si256(_mm256_slli_epi32(x6, 7), _mm256_srli_epi32(x6, 25));

            x2 = _mm256_add_epi32(x2, x7);
            x13 = _mm256_xor_si256(x13, x2);
            x13 = _mm256_shuffle_epi8(x13, rot16);
            x8 = _mm256_add_epi32(x8, x13);
            x7 = _mm256_xor_si256(x7, x8);
            x7 = _mm256_or_si256(_mm256_slli_epi32(x7, 12), _mm256_srli_epi32(x7, 20));
            x2 = _mm256_add_epi32(x2, x7);
            x13 = _mm256_xor_si256(x13, x2);
            x13 = _mm256_shuffle_epi8(x13, rot8);
            x8 = _mm256_add_epi32(x8, x13);
            x7 = _mm256_xor_si256(x7, x8);
            x7 = _mm256_or_si256(_mm256_slli_epi32(x7, 7), _mm256_srli_epi32(x7, 25));

            x3 = _mm256_add_epi32(x3, x4);
            x14 = _mm256_xor_si256(x14, x3);
            x14 = _mm256_shuffle_epi8(x14, rot16);
            x9 = _mm256_add_epi32(x9, x14);
            x4 = _mm256_xor_si256(x4, x9);
            x4 = _mm256_or_si256(_mm256_slli_epi32(x4, 12), _mm256_srli_epi32(x4, 20));
            x3 = _mm256_add_epi32(x3, x4);
            x14 = _mm256_xor_si256(x14, x3);
            x14 = _mm256_shuffle_epi8(x14, rot8);
            x9 = _mm256_add_epi32(x9, x14);
            x4 = _mm256_xor_si256(x4, x9);
            x4 = _mm256_or_si256(_mm256_slli_epi32(x4, 7), _mm256_srli_epi32(x4, 25));
        }

        #pragma GCC unroll 9
        for (int round = 1; round < 10; ++round) {
            x0 = _mm256_add_epi32(x0, x4);
            x12 = _mm256_xor_si256(x12, x0);
            x12 = _mm256_shuffle_epi8(x12, rot16);
            x8 = _mm256_add_epi32(x8, x12);
            x4 = _mm256_xor_si256(x4, x8);
            x4 = _mm256_or_si256(_mm256_slli_epi32(x4, 12), _mm256_srli_epi32(x4, 20));
            x0 = _mm256_add_epi32(x0, x4);
            x12 = _mm256_xor_si256(x12, x0);
            x12 = _mm256_shuffle_epi8(x12, rot8);
            x8 = _mm256_add_epi32(x8, x12);
            x4 = _mm256_xor_si256(x4, x8);
            x4 = _mm256_or_si256(_mm256_slli_epi32(x4, 7), _mm256_srli_epi32(x4, 25));

            x1 = _mm256_add_epi32(x1, x5);
            x13 = _mm256_xor_si256(x13, x1);
            x13 = _mm256_shuffle_epi8(x13, rot16);
            x9 = _mm256_add_epi32(x9, x13);
            x5 = _mm256_xor_si256(x5, x9);
            x5 = _mm256_or_si256(_mm256_slli_epi32(x5, 12), _mm256_srli_epi32(x5, 20));
            x1 = _mm256_add_epi32(x1, x5);
            x13 = _mm256_xor_si256(x13, x1);
            x13 = _mm256_shuffle_epi8(x13, rot8);
            x9 = _mm256_add_epi32(x9, x13);
            x5 = _mm256_xor_si256(x5, x9);
            x5 = _mm256_or_si256(_mm256_slli_epi32(x5, 7), _mm256_srli_epi32(x5, 25));

            x2 = _mm256_add_epi32(x2, x6);
            x14 = _mm256_xor_si256(x14, x2);
            x14 = _mm256_shuffle_epi8(x14, rot16);
            x10 = _mm256_add_epi32(x10, x14);
            x6 = _mm256_xor_si256(x6, x10);
            x6 = _mm256_or_si256(_mm256_slli_epi32(x6, 12), _mm256_srli_epi32(x6, 20));
            x2 = _mm256_add_epi32(x2, x6);
            x14 = _mm256_xor_si256(x14, x2);
            x14 = _mm256_shuffle_epi8(x14, rot8);
            x10 = _mm256_add_epi32(x10, x14);
            x6 = _mm256_xor_si256(x6, x10);
            x6 = _mm256_or_si256(_mm256_slli_epi32(x6, 7), _mm256_srli_epi32(x6, 25));

            x3 = _mm256_add_epi32(x3, x7);
            x15 = _mm256_xor_si256(x15, x3);
            x15 = _mm256_shuffle_epi8(x15, rot16);
            x11 = _mm256_add_epi32(x11, x15);
            x7 = _mm256_xor_si256(x7, x11);
            x7 = _mm256_or_si256(_mm256_slli_epi32(x7, 12), _mm256_srli_epi32(x7, 20));
            x3 = _mm256_add_epi32(x3, x7);
            x15 = _mm256_xor_si256(x15, x3);
            x15 = _mm256_shuffle_epi8(x15, rot8);
            x11 = _mm256_add_epi32(x11, x15);
            x7 = _mm256_xor_si256(x7, x11);
            x7 = _mm256_or_si256(_mm256_slli_epi32(x7, 7), _mm256_srli_epi32(x7, 25));

            x0 = _mm256_add_epi32(x0, x5);
            x15 = _mm256_xor_si256(x15, x0);
            x15 = _mm256_shuffle_epi8(x15, rot16);
            x10 = _mm256_add_epi32(x10, x15);
            x5 = _mm256_xor_si256(x5, x10);
            x5 = _mm256_or_si256(_mm256_slli_epi32(x5, 12), _mm256_srli_epi32(x5, 20));
            x0 = _mm256_add_epi32(x0, x5);
            x15 = _mm256_xor_si256(x15, x0);
            x15 = _mm256_shuffle_epi8(x15, rot8);
            x10 = _mm256_add_epi32(x10, x15);
            x5 = _mm256_xor_si256(x5, x10);
            x5 = _mm256_or_si256(_mm256_slli_epi32(x5, 7), _mm256_srli_epi32(x5, 25));

            x1 = _mm256_add_epi32(x1, x6);
            x12 = _mm256_xor_si256(x12, x1);
            x12 = _mm256_shuffle_epi8(x12, rot16);
            x11 = _mm256_add_epi32(x11, x12);
            x6 = _mm256_xor_si256(x6, x11);
            x6 = _mm256_or_si256(_mm256_slli_epi32(x6, 12), _mm256_srli_epi32(x6, 20));
            x1 = _mm256_add_epi32(x1, x6);
            x12 = _mm256_xor_si256(x12, x1);
            x12 = _mm256_shuffle_epi8(x12, rot8);
            x11 = _mm256_add_epi32(x11, x12);
            x6 = _mm256_xor_si256(x6, x11);
            x6 = _mm256_or_si256(_mm256_slli_epi32(x6, 7), _mm256_srli_epi32(x6, 25));

            x2 = _mm256_add_epi32(x2, x7);
            x13 = _mm256_xor_si256(x13, x2);
            x13 = _mm256_shuffle_epi8(x13, rot16);
            x8 = _mm256_add_epi32(x8, x13);
            x7 = _mm256_xor_si256(x7, x8);
            x7 = _mm256_or_si256(_mm256_slli_epi32(x7, 12), _mm256_srli_epi32(x7, 20));
            x2 = _mm256_add_epi32(x2, x7);
            x13 = _mm256_xor_si256(x13, x2);
            x13 = _mm256_shuffle_epi8(x13, rot8);
            x8 = _mm256_add_epi32(x8, x13);
            x7 = _mm256_xor_si256(x7, x8);
            x7 = _mm256_or_si256(_mm256_slli_epi32(x7, 7), _mm256_srli_epi32(x7, 25));

            x3 = _mm256_add_epi32(x3, x4);
            x14 = _mm256_xor_si256(x14, x3);
            x14 = _mm256_shuffle_epi8(x14, rot16);
            x9 = _mm256_add_epi32(x9, x14);
            x4 = _mm256_xor_si256(x4, x9);
            x4 = _mm256_or_si256(_mm256_slli_epi32(x4, 12), _mm256_srli_epi32(x4, 20));
            x3 = _mm256_add_epi32(x3, x4);
            x14 = _mm256_xor_si256(x14, x3);
            x14 = _mm256_shuffle_epi8(x14, rot8);
            x9 = _mm256_add_epi32(x9, x14);
            x4 = _mm256_xor_si256(x4, x9);
            x4 = _mm256_or_si256(_mm256_slli_epi32(x4, 7), _mm256_srli_epi32(x4, 25));
        }

        x0 = _mm256_add_epi32(x0, x0_base);
        x1 = _mm256_add_epi32(x1, x1_base);
        x2 = _mm256_add_epi32(x2, x2_base);
        x3 = _mm256_add_epi32(x3, x3_base);
        x4 = _mm256_add_epi32(x4, x4_base);
        x5 = _mm256_add_epi32(x5, x5_base);
        x6 = _mm256_add_epi32(x6, x6_base);
        x7 = _mm256_add_epi32(x7, x7_base);
        x8 = _mm256_add_epi32(x8, x8_base);
        x9 = _mm256_add_epi32(x9, x9_base);
        x10 = _mm256_add_epi32(x10, x10_base);
        x11 = _mm256_add_epi32(x11, x11_base);
        x12 = _mm256_add_epi32(x12, x12_base);
        x13 = _mm256_add_epi32(x13, x13_base);
        x14 = _mm256_add_epi32(x14, x14_base);
        x15 = _mm256_add_epi32(x15, x15_base);

        __m256i b0_lo, b1_lo, b2_lo, b3_lo, b4_lo, b5_lo, b6_lo, b7_lo;
        {
            __m256i t0 = _mm256_unpacklo_epi32(x0, x1);
            __m256i t2 = _mm256_unpacklo_epi32(x2, x3);
            __m256i t4 = _mm256_unpacklo_epi32(x4, x5);
            __m256i t6 = _mm256_unpacklo_epi32(x6, x7);
            __m256i t1 = _mm256_unpackhi_epi32(x0, x1);
            __m256i t3 = _mm256_unpackhi_epi32(x2, x3);
            __m256i t5 = _mm256_unpackhi_epi32(x4, x5);
            __m256i t7 = _mm256_unpackhi_epi32(x6, x7);

            __m256i u0 = _mm256_unpacklo_epi64(t0, t2);
            __m256i u4 = _mm256_unpacklo_epi64(t4, t6);
            __m256i u1 = _mm256_unpackhi_epi64(t0, t2);
            __m256i u5 = _mm256_unpackhi_epi64(t4, t6);
            __m256i u2 = _mm256_unpacklo_epi64(t1, t3);
            __m256i u6 = _mm256_unpacklo_epi64(t5, t7);
            __m256i u3 = _mm256_unpackhi_epi64(t1, t3);
            __m256i u7 = _mm256_unpackhi_epi64(t5, t7);

            b0_lo = _mm256_permute2x128_si256(u0, u4, 0x20);
            b4_lo = _mm256_permute2x128_si256(u0, u4, 0x31);
            b1_lo = _mm256_permute2x128_si256(u1, u5, 0x20);
            b5_lo = _mm256_permute2x128_si256(u1, u5, 0x31);
            b2_lo = _mm256_permute2x128_si256(u2, u6, 0x20);
            b6_lo = _mm256_permute2x128_si256(u2, u6, 0x31);
            b3_lo = _mm256_permute2x128_si256(u3, u7, 0x20);
            b7_lo = _mm256_permute2x128_si256(u3, u7, 0x31);
        }
        
        __m256i b0_hi, b1_hi, b2_hi, b3_hi, b4_hi, b5_hi, b6_hi, b7_hi;
        {
            __m256i t0 = _mm256_unpacklo_epi32(x8, x9);
            __m256i t2 = _mm256_unpacklo_epi32(x10, x11);
            __m256i t4 = _mm256_unpacklo_epi32(x12, x13);
            __m256i t6 = _mm256_unpacklo_epi32(x14, x15);
            __m256i t1 = _mm256_unpackhi_epi32(x8, x9);
            __m256i t3 = _mm256_unpackhi_epi32(x10, x11);
            __m256i t5 = _mm256_unpackhi_epi32(x12, x13);
            __m256i t7 = _mm256_unpackhi_epi32(x14, x15);

            __m256i u0 = _mm256_unpacklo_epi64(t0, t2);
            __m256i u4 = _mm256_unpacklo_epi64(t4, t6);
            __m256i u1 = _mm256_unpackhi_epi64(t0, t2);
            __m256i u5 = _mm256_unpackhi_epi64(t4, t6);
            __m256i u2 = _mm256_unpacklo_epi64(t1, t3);
            __m256i u6 = _mm256_unpacklo_epi64(t5, t7);
            __m256i u3 = _mm256_unpackhi_epi64(t1, t3);
            __m256i u7 = _mm256_unpackhi_epi64(t5, t7);

            b0_hi = _mm256_permute2x128_si256(u0, u4, 0x20);
            b4_hi = _mm256_permute2x128_si256(u0, u4, 0x31);
            b1_hi = _mm256_permute2x128_si256(u1, u5, 0x20);
            b5_hi = _mm256_permute2x128_si256(u1, u5, 0x31);
            b2_hi = _mm256_permute2x128_si256(u2, u6, 0x20);
            b6_hi = _mm256_permute2x128_si256(u2, u6, 0x31);
            b3_hi = _mm256_permute2x128_si256(u3, u7, 0x20);
            b7_hi = _mm256_permute2x128_si256(u3, u7, 0x31);
        }

        _mm256_store_si256(curr_out, _mm256_xor_si256(b0_lo, _mm256_load_si256(curr_txt)));
        _mm256_store_si256(curr_out + 1, _mm256_xor_si256(b0_hi, _mm256_load_si256(curr_txt + 1)));
        _mm256_store_si256(curr_out + 2, _mm256_xor_si256(b1_lo, _mm256_load_si256(curr_txt + 2)));
        _mm256_store_si256(curr_out + 3, _mm256_xor_si256(b1_hi, _mm256_load_si256(curr_txt + 3)));
        _mm256_store_si256(curr_out + 4, _mm256_xor_si256(b2_lo, _mm256_load_si256(curr_txt + 4)));
        _mm256_store_si256(curr_out + 5, _mm256_xor_si256(b2_hi, _mm256_load_si256(curr_txt + 5)));
        _mm256_store_si256(curr_out + 6, _mm256_xor_si256(b3_lo, _mm256_load_si256(curr_txt + 6)));
        _mm256_store_si256(curr_out + 7, _mm256_xor_si256(b3_hi, _mm256_load_si256(curr_txt + 7)));
        _mm256_store_si256(curr_out + 8, _mm256_xor_si256(b4_lo, _mm256_load_si256(curr_txt + 8)));
        _mm256_store_si256(curr_out + 9, _mm256_xor_si256(b4_hi, _mm256_load_si256(curr_txt + 9)));
        _mm256_store_si256(curr_out + 10, _mm256_xor_si256(b5_lo, _mm256_load_si256(curr_txt + 10)));
        _mm256_store_si256(curr_out + 11, _mm256_xor_si256(b5_hi, _mm256_load_si256(curr_txt + 11)));
        _mm256_store_si256(curr_out + 12, _mm256_xor_si256(b6_lo, _mm256_load_si256(curr_txt + 12)));
        _mm256_store_si256(curr_out + 13, _mm256_xor_si256(b6_hi, _mm256_load_si256(curr_txt + 13)));
        _mm256_store_si256(curr_out + 14, _mm256_xor_si256(b7_lo, _mm256_load_si256(curr_txt + 14)));
        _mm256_store_si256(curr_out + 15, _mm256_xor_si256(b7_hi, _mm256_load_si256(curr_txt + 15)));

        x12_base = _mm256_add_epi32(x12_base, add_eight);
    }

    // Remaining blocks
    if (full_size < padded_size) {
        x0 = x0_first_add, x1 = x1_first_add, x2 = x2_first_add, x3 = x3_first_add;
        x4 = x4_base, x5 = x5_base, x6 = x6_base, x7 = x7_base;
        x8 = x8_base, x9 = x9_base, x10 = x10_base, x11 = x11_base;
        x12 = x12_base, x13 = x13_base, x14 = x14_base, x15 = x15_base;

        {
            x12 = _mm256_xor_si256(x12, x0);
            x12 = _mm256_shuffle_epi8(x12, rot16);
            x8 = _mm256_add_epi32(x8, x12);
            x4 = _mm256_xor_si256(x4, x8);
            x4 = _mm256_or_si256(_mm256_slli_epi32(x4, 12), _mm256_srli_epi32(x4, 20));
            x0 = _mm256_add_epi32(x0, x4);
            x12 = _mm256_xor_si256(x12, x0);
            x12 = _mm256_shuffle_epi8(x12, rot8);
            x8 = _mm256_add_epi32(x8, x12);
            x4 = _mm256_xor_si256(x4, x8);
            x4 = _mm256_or_si256(_mm256_slli_epi32(x4, 7), _mm256_srli_epi32(x4, 25));

            x13 = _mm256_xor_si256(x13, x1);
            x13 = _mm256_shuffle_epi8(x13, rot16);
            x9 = _mm256_add_epi32(x9, x13);
            x5 = _mm256_xor_si256(x5, x9);
            x5 = _mm256_or_si256(_mm256_slli_epi32(x5, 12), _mm256_srli_epi32(x5, 20));
            x1 = _mm256_add_epi32(x1, x5);
            x13 = _mm256_xor_si256(x13, x1);
            x13 = _mm256_shuffle_epi8(x13, rot8);
            x9 = _mm256_add_epi32(x9, x13);
            x5 = _mm256_xor_si256(x5, x9);
            x5 = _mm256_or_si256(_mm256_slli_epi32(x5, 7), _mm256_srli_epi32(x5, 25));

            x14 = _mm256_xor_si256(x14, x2);
            x14 = _mm256_shuffle_epi8(x14, rot16);
            x10 = _mm256_add_epi32(x10, x14);
            x6 = _mm256_xor_si256(x6, x10);
            x6 = _mm256_or_si256(_mm256_slli_epi32(x6, 12), _mm256_srli_epi32(x6, 20));
            x2 = _mm256_add_epi32(x2, x6);
            x14 = _mm256_xor_si256(x14, x2);
            x14 = _mm256_shuffle_epi8(x14, rot8);
            x10 = _mm256_add_epi32(x10, x14);
            x6 = _mm256_xor_si256(x6, x10);
            x6 = _mm256_or_si256(_mm256_slli_epi32(x6, 7), _mm256_srli_epi32(x6, 25));

            x15 = _mm256_xor_si256(x15, x3);
            x15 = _mm256_shuffle_epi8(x15, rot16);
            x11 = _mm256_add_epi32(x11, x15);
            x7 = _mm256_xor_si256(x7, x11);
            x7 = _mm256_or_si256(_mm256_slli_epi32(x7, 12), _mm256_srli_epi32(x7, 20));
            x3 = _mm256_add_epi32(x3, x7);
            x15 = _mm256_xor_si256(x15, x3);
            x15 = _mm256_shuffle_epi8(x15, rot8);
            x11 = _mm256_add_epi32(x11, x15);
            x7 = _mm256_xor_si256(x7, x11);
            x7 = _mm256_or_si256(_mm256_slli_epi32(x7, 7), _mm256_srli_epi32(x7, 25));

            x0 = _mm256_add_epi32(x0, x5);
            x15 = _mm256_xor_si256(x15, x0);
            x15 = _mm256_shuffle_epi8(x15, rot16);
            x10 = _mm256_add_epi32(x10, x15);
            x5 = _mm256_xor_si256(x5, x10);
            x5 = _mm256_or_si256(_mm256_slli_epi32(x5, 12), _mm256_srli_epi32(x5, 20));
            x0 = _mm256_add_epi32(x0, x5);
            x15 = _mm256_xor_si256(x15, x0);
            x15 = _mm256_shuffle_epi8(x15, rot8);
            x10 = _mm256_add_epi32(x10, x15);
            x5 = _mm256_xor_si256(x5, x10);
            x5 = _mm256_or_si256(_mm256_slli_epi32(x5, 7), _mm256_srli_epi32(x5, 25));

            x1 = _mm256_add_epi32(x1, x6);
            x12 = _mm256_xor_si256(x12, x1);
            x12 = _mm256_shuffle_epi8(x12, rot16);
            x11 = _mm256_add_epi32(x11, x12);
            x6 = _mm256_xor_si256(x6, x11);
            x6 = _mm256_or_si256(_mm256_slli_epi32(x6, 12), _mm256_srli_epi32(x6, 20));
            x1 = _mm256_add_epi32(x1, x6);
            x12 = _mm256_xor_si256(x12, x1);
            x12 = _mm256_shuffle_epi8(x12, rot8);
            x11 = _mm256_add_epi32(x11, x12);
            x6 = _mm256_xor_si256(x6, x11);
            x6 = _mm256_or_si256(_mm256_slli_epi32(x6, 7), _mm256_srli_epi32(x6, 25));

            x2 = _mm256_add_epi32(x2, x7);
            x13 = _mm256_xor_si256(x13, x2);
            x13 = _mm256_shuffle_epi8(x13, rot16);
            x8 = _mm256_add_epi32(x8, x13);
            x7 = _mm256_xor_si256(x7, x8);
            x7 = _mm256_or_si256(_mm256_slli_epi32(x7, 12), _mm256_srli_epi32(x7, 20));
            x2 = _mm256_add_epi32(x2, x7);
            x13 = _mm256_xor_si256(x13, x2);
            x13 = _mm256_shuffle_epi8(x13, rot8);
            x8 = _mm256_add_epi32(x8, x13);
            x7 = _mm256_xor_si256(x7, x8);
            x7 = _mm256_or_si256(_mm256_slli_epi32(x7, 7), _mm256_srli_epi32(x7, 25));

            x3 = _mm256_add_epi32(x3, x4);
            x14 = _mm256_xor_si256(x14, x3);
            x14 = _mm256_shuffle_epi8(x14, rot16);
            x9 = _mm256_add_epi32(x9, x14);
            x4 = _mm256_xor_si256(x4, x9);
            x4 = _mm256_or_si256(_mm256_slli_epi32(x4, 12), _mm256_srli_epi32(x4, 20));
            x3 = _mm256_add_epi32(x3, x4);
            x14 = _mm256_xor_si256(x14, x3);
            x14 = _mm256_shuffle_epi8(x14, rot8);
            x9 = _mm256_add_epi32(x9, x14);
            x4 = _mm256_xor_si256(x4, x9);
            x4 = _mm256_or_si256(_mm256_slli_epi32(x4, 7), _mm256_srli_epi32(x4, 25));
        }

        #pragma GCC unroll 9
        for (int round = 1; round < 10; ++round) {
            x0 = _mm256_add_epi32(x0, x4);
            x12 = _mm256_xor_si256(x12, x0);
            x12 = _mm256_shuffle_epi8(x12, rot16);
            x8 = _mm256_add_epi32(x8, x12);
            x4 = _mm256_xor_si256(x4, x8);
            x4 = _mm256_or_si256(_mm256_slli_epi32(x4, 12), _mm256_srli_epi32(x4, 20));
            x0 = _mm256_add_epi32(x0, x4);
            x12 = _mm256_xor_si256(x12, x0);
            x12 = _mm256_shuffle_epi8(x12, rot8);
            x8 = _mm256_add_epi32(x8, x12);
            x4 = _mm256_xor_si256(x4, x8);
            x4 = _mm256_or_si256(_mm256_slli_epi32(x4, 7), _mm256_srli_epi32(x4, 25));

            x1 = _mm256_add_epi32(x1, x5);
            x13 = _mm256_xor_si256(x13, x1);
            x13 = _mm256_shuffle_epi8(x13, rot16);
            x9 = _mm256_add_epi32(x9, x13);
            x5 = _mm256_xor_si256(x5, x9);
            x5 = _mm256_or_si256(_mm256_slli_epi32(x5, 12), _mm256_srli_epi32(x5, 20));
            x1 = _mm256_add_epi32(x1, x5);
            x13 = _mm256_xor_si256(x13, x1);
            x13 = _mm256_shuffle_epi8(x13, rot8);
            x9 = _mm256_add_epi32(x9, x13);
            x5 = _mm256_xor_si256(x5, x9);
            x5 = _mm256_or_si256(_mm256_slli_epi32(x5, 7), _mm256_srli_epi32(x5, 25));

            x2 = _mm256_add_epi32(x2, x6);
            x14 = _mm256_xor_si256(x14, x2);
            x14 = _mm256_shuffle_epi8(x14, rot16);
            x10 = _mm256_add_epi32(x10, x14);
            x6 = _mm256_xor_si256(x6, x10);
            x6 = _mm256_or_si256(_mm256_slli_epi32(x6, 12), _mm256_srli_epi32(x6, 20));
            x2 = _mm256_add_epi32(x2, x6);
            x14 = _mm256_xor_si256(x14, x2);
            x14 = _mm256_shuffle_epi8(x14, rot8);
            x10 = _mm256_add_epi32(x10, x14);
            x6 = _mm256_xor_si256(x6, x10);
            x6 = _mm256_or_si256(_mm256_slli_epi32(x6, 7), _mm256_srli_epi32(x6, 25));

            x3 = _mm256_add_epi32(x3, x7);
            x15 = _mm256_xor_si256(x15, x3);
            x15 = _mm256_shuffle_epi8(x15, rot16);
            x11 = _mm256_add_epi32(x11, x15);
            x7 = _mm256_xor_si256(x7, x11);
            x7 = _mm256_or_si256(_mm256_slli_epi32(x7, 12), _mm256_srli_epi32(x7, 20));
            x3 = _mm256_add_epi32(x3, x7);
            x15 = _mm256_xor_si256(x15, x3);
            x15 = _mm256_shuffle_epi8(x15, rot8);
            x11 = _mm256_add_epi32(x11, x15);
            x7 = _mm256_xor_si256(x7, x11);
            x7 = _mm256_or_si256(_mm256_slli_epi32(x7, 7), _mm256_srli_epi32(x7, 25));

            x0 = _mm256_add_epi32(x0, x5);
            x15 = _mm256_xor_si256(x15, x0);
            x15 = _mm256_shuffle_epi8(x15, rot16);
            x10 = _mm256_add_epi32(x10, x15);
            x5 = _mm256_xor_si256(x5, x10);
            x5 = _mm256_or_si256(_mm256_slli_epi32(x5, 12), _mm256_srli_epi32(x5, 20));
            x0 = _mm256_add_epi32(x0, x5);
            x15 = _mm256_xor_si256(x15, x0);
            x15 = _mm256_shuffle_epi8(x15, rot8);
            x10 = _mm256_add_epi32(x10, x15);
            x5 = _mm256_xor_si256(x5, x10);
            x5 = _mm256_or_si256(_mm256_slli_epi32(x5, 7), _mm256_srli_epi32(x5, 25));

            x1 = _mm256_add_epi32(x1, x6);
            x12 = _mm256_xor_si256(x12, x1);
            x12 = _mm256_shuffle_epi8(x12, rot16);
            x11 = _mm256_add_epi32(x11, x12);
            x6 = _mm256_xor_si256(x6, x11);
            x6 = _mm256_or_si256(_mm256_slli_epi32(x6, 12), _mm256_srli_epi32(x6, 20));
            x1 = _mm256_add_epi32(x1, x6);
            x12 = _mm256_xor_si256(x12, x1);
            x12 = _mm256_shuffle_epi8(x12, rot8);
            x11 = _mm256_add_epi32(x11, x12);
            x6 = _mm256_xor_si256(x6, x11);
            x6 = _mm256_or_si256(_mm256_slli_epi32(x6, 7), _mm256_srli_epi32(x6, 25));

            x2 = _mm256_add_epi32(x2, x7);
            x13 = _mm256_xor_si256(x13, x2);
            x13 = _mm256_shuffle_epi8(x13, rot16);
            x8 = _mm256_add_epi32(x8, x13);
            x7 = _mm256_xor_si256(x7, x8);
            x7 = _mm256_or_si256(_mm256_slli_epi32(x7, 12), _mm256_srli_epi32(x7, 20));
            x2 = _mm256_add_epi32(x2, x7);
            x13 = _mm256_xor_si256(x13, x2);
            x13 = _mm256_shuffle_epi8(x13, rot8);
            x8 = _mm256_add_epi32(x8, x13);
            x7 = _mm256_xor_si256(x7, x8);
            x7 = _mm256_or_si256(_mm256_slli_epi32(x7, 7), _mm256_srli_epi32(x7, 25));

            x3 = _mm256_add_epi32(x3, x4);
            x14 = _mm256_xor_si256(x14, x3);
            x14 = _mm256_shuffle_epi8(x14, rot16);
            x9 = _mm256_add_epi32(x9, x14);
            x4 = _mm256_xor_si256(x4, x9);
            x4 = _mm256_or_si256(_mm256_slli_epi32(x4, 12), _mm256_srli_epi32(x4, 20));
            x3 = _mm256_add_epi32(x3, x4);
            x14 = _mm256_xor_si256(x14, x3);
            x14 = _mm256_shuffle_epi8(x14, rot8);
            x9 = _mm256_add_epi32(x9, x14);
            x4 = _mm256_xor_si256(x4, x9);
            x4 = _mm256_or_si256(_mm256_slli_epi32(x4, 7), _mm256_srli_epi32(x4, 25));
        }

        x0 = _mm256_add_epi32(x0, x0_base);
        x1 = _mm256_add_epi32(x1, x1_base);
        x2 = _mm256_add_epi32(x2, x2_base);
        x3 = _mm256_add_epi32(x3, x3_base);
        x4 = _mm256_add_epi32(x4, x4_base);
        x5 = _mm256_add_epi32(x5, x5_base);
        x6 = _mm256_add_epi32(x6, x6_base);
        x7 = _mm256_add_epi32(x7, x7_base);
        x8 = _mm256_add_epi32(x8, x8_base);
        x9 = _mm256_add_epi32(x9, x9_base);
        x10 = _mm256_add_epi32(x10, x10_base);
        x11 = _mm256_add_epi32(x11, x11_base);
        x12 = _mm256_add_epi32(x12, x12_base);
        x13 = _mm256_add_epi32(x13, x13_base);
        x14 = _mm256_add_epi32(x14, x14_base);
        x15 = _mm256_add_epi32(x15, x15_base);

        __m256i b0_lo, b1_lo, b2_lo, b3_lo, b4_lo, b5_lo, b6_lo, b7_lo;
        {
            __m256i t0 = _mm256_unpacklo_epi32(x0, x1);
            __m256i t2 = _mm256_unpacklo_epi32(x2, x3);
            __m256i t4 = _mm256_unpacklo_epi32(x4, x5);
            __m256i t6 = _mm256_unpacklo_epi32(x6, x7);
            __m256i t1 = _mm256_unpackhi_epi32(x0, x1);
            __m256i t3 = _mm256_unpackhi_epi32(x2, x3);
            __m256i t5 = _mm256_unpackhi_epi32(x4, x5);
            __m256i t7 = _mm256_unpackhi_epi32(x6, x7);

            __m256i u0 = _mm256_unpacklo_epi64(t0, t2);
            __m256i u4 = _mm256_unpacklo_epi64(t4, t6);
            __m256i u1 = _mm256_unpackhi_epi64(t0, t2);
            __m256i u5 = _mm256_unpackhi_epi64(t4, t6);
            __m256i u2 = _mm256_unpacklo_epi64(t1, t3);
            __m256i u6 = _mm256_unpacklo_epi64(t5, t7);
            __m256i u3 = _mm256_unpackhi_epi64(t1, t3);
            __m256i u7 = _mm256_unpackhi_epi64(t5, t7);
            
            b0_lo = _mm256_permute2x128_si256(u0, u4, 0x20);
            b4_lo = _mm256_permute2x128_si256(u0, u4, 0x31);
            b1_lo = _mm256_permute2x128_si256(u1, u5, 0x20);
            b5_lo = _mm256_permute2x128_si256(u1, u5, 0x31);
            b2_lo = _mm256_permute2x128_si256(u2, u6, 0x20);
            b6_lo = _mm256_permute2x128_si256(u2, u6, 0x31);
            b3_lo = _mm256_permute2x128_si256(u3, u7, 0x20);
            b7_lo = _mm256_permute2x128_si256(u3, u7, 0x31);
        }
    
        __m256i b0_hi, b1_hi, b2_hi, b3_hi, b4_hi, b5_hi, b6_hi;
        {
            __m256i t0 = _mm256_unpacklo_epi32(x8, x9);
            __m256i t2 = _mm256_unpacklo_epi32(x10, x11);
            __m256i t4 = _mm256_unpacklo_epi32(x12, x13);
            __m256i t6 = _mm256_unpacklo_epi32(x14, x15);
            __m256i t1 = _mm256_unpackhi_epi32(x8, x9);
            __m256i t3 = _mm256_unpackhi_epi32(x10, x11);
            __m256i t5 = _mm256_unpackhi_epi32(x12, x13);
            __m256i t7 = _mm256_unpackhi_epi32(x14, x15);

            __m256i u0 = _mm256_unpacklo_epi64(t0, t2);
            __m256i u4 = _mm256_unpacklo_epi64(t4, t6);
            __m256i u1 = _mm256_unpackhi_epi64(t0, t2);
            __m256i u5 = _mm256_unpackhi_epi64(t4, t6);
            __m256i u2 = _mm256_unpacklo_epi64(t1, t3);
            __m256i u6 = _mm256_unpacklo_epi64(t5, t7);
            __m256i u3 = _mm256_unpackhi_epi64(t1, t3);
            __m256i u7 = _mm256_unpackhi_epi64(t5, t7);

            b0_hi = _mm256_permute2x128_si256(u0, u4, 0x20);
            b4_hi = _mm256_permute2x128_si256(u0, u4, 0x31);
            b1_hi = _mm256_permute2x128_si256(u1, u5, 0x20);
            b5_hi = _mm256_permute2x128_si256(u1, u5, 0x31);
            b2_hi = _mm256_permute2x128_si256(u2, u6, 0x20);
            b6_hi = _mm256_permute2x128_si256(u2, u6, 0x31);
            b3_hi = _mm256_permute2x128_si256(u3, u7, 0x20);
        }
        

        switch ((padded_size - full_size) >> 5) {
            case 15: _mm256_store_si256(curr_out + 14, _mm256_xor_si256(b7_lo, _mm256_load_si256(curr_txt + 14))); /* fall through */
            case 14: _mm256_store_si256(curr_out + 13, _mm256_xor_si256(b6_hi, _mm256_load_si256(curr_txt + 13))); /* fall through */
            case 13: _mm256_store_si256(curr_out + 12, _mm256_xor_si256(b6_lo, _mm256_load_si256(curr_txt + 12))); /* fall through */
            case 12: _mm256_store_si256(curr_out + 11, _mm256_xor_si256(b5_hi, _mm256_load_si256(curr_txt + 11))); /* fall through */
            case 11: _mm256_store_si256(curr_out + 10, _mm256_xor_si256(b5_lo, _mm256_load_si256(curr_txt + 10))); /* fall through */
            case 10: _mm256_store_si256(curr_out + 9,  _mm256_xor_si256(b4_hi, _mm256_load_si256(curr_txt + 9)));  /* fall through */
            case 9:  _mm256_store_si256(curr_out + 8,  _mm256_xor_si256(b4_lo, _mm256_load_si256(curr_txt + 8)));  /* fall through */
            case 8:  _mm256_store_si256(curr_out + 7,  _mm256_xor_si256(b3_hi, _mm256_load_si256(curr_txt + 7)));  /* fall through */
            case 7:  _mm256_store_si256(curr_out + 6,  _mm256_xor_si256(b3_lo, _mm256_load_si256(curr_txt + 6)));  /* fall through */
            case 6:  _mm256_store_si256(curr_out + 5,  _mm256_xor_si256(b2_hi, _mm256_load_si256(curr_txt + 5)));  /* fall through */
            case 5:  _mm256_store_si256(curr_out + 4,  _mm256_xor_si256(b2_lo, _mm256_load_si256(curr_txt + 4)));  /* fall through */
            case 4:  _mm256_store_si256(curr_out + 3,  _mm256_xor_si256(b1_hi, _mm256_load_si256(curr_txt + 3)));  /* fall through */
            case 3:  _mm256_store_si256(curr_out + 2,  _mm256_xor_si256(b1_lo, _mm256_load_si256(curr_txt + 2)));  /* fall through */
            case 2:  _mm256_store_si256(curr_out + 1,  _mm256_xor_si256(b0_hi, _mm256_load_si256(curr_txt + 1)));  /* fall through */
            default:  _mm256_store_si256(curr_out,  _mm256_xor_si256(b0_lo, _mm256_load_si256(curr_txt)));  break; // this is the case 1
        }
    }

}
