#include "chacha_poly1305.h"
#include <immintrin.h>
#include <stdalign.h>

// I should calculate the r/s of the Poly in the reminder part of the chacha

void chacha20_poly1305_aead_best(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out) {
    // CHACHA20 Encryption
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
            __m256i *first_qr[4][4] = {
                {&x0, &x4, &x8, &x12},
                {&x1, &x5, &x9, &x13},
                {&x2, &x6, &x10, &x14},
                {&x3, &x7, &x11, &x15}
            };

            for (int qr_i = 0; qr_i < 4; ++qr_i) {
                __m256i *a = first_qr[qr_i][0];
                __m256i *b = first_qr[qr_i][1];
                __m256i *c = first_qr[qr_i][2];
                __m256i *d = first_qr[qr_i][3];

                *d = _mm256_xor_si256(*d, *a);
                *d = _mm256_shuffle_epi8(*d, rot16);
                *c = _mm256_add_epi32(*c, *d);
                *b = _mm256_xor_si256(*b, *c);
                *b = _mm256_or_si256(_mm256_slli_epi32(*b, 12), _mm256_srli_epi32(*b, 20));
                *a = _mm256_add_epi32(*a, *b);
                *d = _mm256_xor_si256(*d, *a);
                *d = _mm256_shuffle_epi8(*d, rot8);
                *c = _mm256_add_epi32(*c, *d);
                *b = _mm256_xor_si256(*b, *c);
                *b = _mm256_or_si256(_mm256_slli_epi32(*b, 7), _mm256_srli_epi32(*b, 25));
            }

            __m256i *diag_qr[4][4] = {
                {&x0, &x5, &x10, &x15},
                {&x1, &x6, &x11, &x12},
                {&x2, &x7, &x8, &x13},
                {&x3, &x4, &x9, &x14}
            };

            for (int qr_i = 0; qr_i < 4; ++qr_i) {
                __m256i *a = diag_qr[qr_i][0];
                __m256i *b = diag_qr[qr_i][1];
                __m256i *c = diag_qr[qr_i][2];
                __m256i *d = diag_qr[qr_i][3];

                *a = _mm256_add_epi32(*a, *b);
                *d = _mm256_xor_si256(*d, *a);
                *d = _mm256_shuffle_epi8(*d, rot16);
                *c = _mm256_add_epi32(*c, *d);
                *b = _mm256_xor_si256(*b, *c);
                *b = _mm256_or_si256(_mm256_slli_epi32(*b, 12), _mm256_srli_epi32(*b, 20));
                *a = _mm256_add_epi32(*a, *b);
                *d = _mm256_xor_si256(*d, *a);
                *d = _mm256_shuffle_epi8(*d, rot8);
                *c = _mm256_add_epi32(*c, *d);
                *b = _mm256_xor_si256(*b, *c);
                *b = _mm256_or_si256(_mm256_slli_epi32(*b, 7), _mm256_srli_epi32(*b, 25));
            }
        }

        #pragma GCC unroll 9
        for (int round = 1; round < 10; ++round) {
            __m256i *round_qr[8][4] = {
                {&x0, &x4, &x8, &x12},
                {&x1, &x5, &x9, &x13},
                {&x2, &x6, &x10, &x14},
                {&x3, &x7, &x11, &x15},
                {&x0, &x5, &x10, &x15},
                {&x1, &x6, &x11, &x12},
                {&x2, &x7, &x8, &x13},
                {&x3, &x4, &x9, &x14}
            };

            for (int qr_i = 0; qr_i < 8; ++qr_i) {
                __m256i *a = round_qr[qr_i][0];
                __m256i *b = round_qr[qr_i][1];
                __m256i *c = round_qr[qr_i][2];
                __m256i *d = round_qr[qr_i][3];

                *a = _mm256_add_epi32(*a, *b);
                *d = _mm256_xor_si256(*d, *a);
                *d = _mm256_shuffle_epi8(*d, rot16);
                *c = _mm256_add_epi32(*c, *d);
                *b = _mm256_xor_si256(*b, *c);
                *b = _mm256_or_si256(_mm256_slli_epi32(*b, 12), _mm256_srli_epi32(*b, 20));
                *a = _mm256_add_epi32(*a, *b);
                *d = _mm256_xor_si256(*d, *a);
                *d = _mm256_shuffle_epi8(*d, rot8);
                *c = _mm256_add_epi32(*c, *d);
                *b = _mm256_xor_si256(*b, *c);
                *b = _mm256_or_si256(_mm256_slli_epi32(*b, 7), _mm256_srli_epi32(*b, 25));
            }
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


    // Remaining blocks + POLY
    // set the last of x_12 to 0
    if (full_size < padded_size) {
        x0 = x0_first_add, x1 = x1_first_add, x2 = x2_first_add, x3 = x3_first_add;
        x4 = x4_base, x5 = x5_base, x6 = x6_base, x7 = x7_base;
        x8 = x8_base, x9 = x9_base, x10 = x10_base, x11 = x11_base;
        x12 = x12_base, x13 = x13_base, x14 = x14_base, x15 = x15_base;

        

        {
            __m256i *first_qr[4][4] = {
                {&x0, &x4, &x8, &x12},
                {&x1, &x5, &x9, &x13},
                {&x2, &x6, &x10, &x14},
                {&x3, &x7, &x11, &x15}
            };

            for (int qr_i = 0; qr_i < 4; ++qr_i) {
                __m256i *a = first_qr[qr_i][0];
                __m256i *b = first_qr[qr_i][1];
                __m256i *c = first_qr[qr_i][2];
                __m256i *d = first_qr[qr_i][3];

                *d = _mm256_xor_si256(*d, *a);
                *d = _mm256_shuffle_epi8(*d, rot16);
                *c = _mm256_add_epi32(*c, *d);
                *b = _mm256_xor_si256(*b, *c);
                *b = _mm256_or_si256(_mm256_slli_epi32(*b, 12), _mm256_srli_epi32(*b, 20));
                *a = _mm256_add_epi32(*a, *b);
                *d = _mm256_xor_si256(*d, *a);
                *d = _mm256_shuffle_epi8(*d, rot8);
                *c = _mm256_add_epi32(*c, *d);
                *b = _mm256_xor_si256(*b, *c);
                *b = _mm256_or_si256(_mm256_slli_epi32(*b, 7), _mm256_srli_epi32(*b, 25));
            }

            __m256i *diag_qr[4][4] = {
                {&x0, &x5, &x10, &x15},
                {&x1, &x6, &x11, &x12},
                {&x2, &x7, &x8, &x13},
                {&x3, &x4, &x9, &x14}
            };

            for (int qr_i = 0; qr_i < 4; ++qr_i) {
                __m256i *a = diag_qr[qr_i][0];
                __m256i *b = diag_qr[qr_i][1];
                __m256i *c = diag_qr[qr_i][2];
                __m256i *d = diag_qr[qr_i][3];

                *a = _mm256_add_epi32(*a, *b);
                *d = _mm256_xor_si256(*d, *a);
                *d = _mm256_shuffle_epi8(*d, rot16);
                *c = _mm256_add_epi32(*c, *d);
                *b = _mm256_xor_si256(*b, *c);
                *b = _mm256_or_si256(_mm256_slli_epi32(*b, 12), _mm256_srli_epi32(*b, 20));
                *a = _mm256_add_epi32(*a, *b);
                *d = _mm256_xor_si256(*d, *a);
                *d = _mm256_shuffle_epi8(*d, rot8);
                *c = _mm256_add_epi32(*c, *d);
                *b = _mm256_xor_si256(*b, *c);
                *b = _mm256_or_si256(_mm256_slli_epi32(*b, 7), _mm256_srli_epi32(*b, 25));
            }
        }

        #pragma GCC unroll 9
        for (int round = 1; round < 10; ++round) {
            __m256i *round_qr[8][4] = {
                {&x0, &x4, &x8, &x12},
                {&x1, &x5, &x9, &x13},
                {&x2, &x6, &x10, &x14},
                {&x3, &x7, &x11, &x15},
                {&x0, &x5, &x10, &x15},
                {&x1, &x6, &x11, &x12},
                {&x2, &x7, &x8, &x13},
                {&x3, &x4, &x9, &x14}
            };

            for (int qr_i = 0; qr_i < 8; ++qr_i) {
                __m256i *a = round_qr[qr_i][0];
                __m256i *b = round_qr[qr_i][1];
                __m256i *c = round_qr[qr_i][2];
                __m256i *d = round_qr[qr_i][3];

                *a = _mm256_add_epi32(*a, *b);
                *d = _mm256_xor_si256(*d, *a);
                *d = _mm256_shuffle_epi8(*d, rot16);
                *c = _mm256_add_epi32(*c, *d);
                *b = _mm256_xor_si256(*b, *c);
                *b = _mm256_or_si256(_mm256_slli_epi32(*b, 12), _mm256_srli_epi32(*b, 20));
                *a = _mm256_add_epi32(*a, *b);
                *d = _mm256_xor_si256(*d, *a);
                *d = _mm256_shuffle_epi8(*d, rot8);
                *c = _mm256_add_epi32(*c, *d);
                *b = _mm256_xor_si256(*b, *c);
                *b = _mm256_or_si256(_mm256_slli_epi32(*b, 7), _mm256_srli_epi32(*b, 25));
            }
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
    
    // POLY1305 MAC Generation
    uint32_t working_state[16] = {
        0x61707865, 0x3320646e, 0x79622d32, 0x6b206574,
        k[0], k[1], k[2], k[3],
        k[4], k[5], k[6], k[7],
        0, n[0], n[1], n[2]
    };
    const uint32_t cipher[16] = {
        0x61707865, 0x3320646e, 0x79622d32, 0x6b206574,
        k[0], k[1], k[2], k[3],
        k[4], k[5], k[6], k[7],
        0, n[0], n[1], n[2]
    };

    for (int double_round = 0; double_round < 10; ++double_round) {
        const int qr_indices[8][4] = {
            {0, 4, 8, 12},
            {1, 5, 9, 13},
            {2, 6, 10, 14},
            {3, 7, 11, 15},
            {0, 5, 10, 15},
            {1, 6, 11, 12},
            {2, 7, 8, 13},
            {3, 4, 9, 14}
        };

        for (int qr_i = 0; qr_i < 8; ++qr_i) {
            uint32_t *a = &working_state[qr_indices[qr_i][0]];
            uint32_t *b = &working_state[qr_indices[qr_i][1]];
            uint32_t *c = &working_state[qr_indices[qr_i][2]];
            uint32_t *d = &working_state[qr_indices[qr_i][3]];

            *a += *b;
            *d ^= *a;
            *d = (*d << 16) | (*d >> 16);
            *c += *d;
            *b ^= *c;
            *b = (*b << 12) | (*b >> 20);
            *a += *b;
            *d ^= *a;
            *d = (*d << 8) | (*d >> 24);
            *c += *d;
            *b ^= *c;
            *b = (*b << 7) | (*b >> 25);
        }
    }

    for (int word_i = 0; word_i < 8; ++word_i) {
        working_state[word_i] += cipher[word_i];
    }

    unsigned __int128 r, s;
    memcpy(&r, working_state, 16);
    r &= ((unsigned __int128)0x0ffffffc0ffffffc << 64) | 0x0ffffffc0fffffff;
    memcpy(&s, working_state + 4, 16);

    const unsigned __int128 mask65 = (((unsigned __int128)1 << 65) - 1);
    const unsigned __int128 pow63  = ((unsigned __int128)1 << 63);

    const unsigned __int128 pr0 = r & mask65;
    const unsigned __int128 pr1 = r >> 65;

    unsigned __int128 acc0 = 0;
    unsigned __int128 acc1 = 0;

    for (int poly_part = 0; poly_part < 2; ++poly_part) {
        const uint8_t *poly_data = poly_part == 0 ? aad : out;
        const uint64_t poly_len = poly_part == 0 ? aad_len : ptxt_size;
        uint64_t poly_i = 0;

        for (; poly_i + 64 <= poly_len; poly_i += 64) {
            unsigned __int128 poly_blocks[4];

            memcpy(&poly_blocks[0], poly_data + poly_i +  0, 16);
            memcpy(&poly_blocks[1], poly_data + poly_i + 16, 16);
            memcpy(&poly_blocks[2], poly_data + poly_i + 32, 16);
            memcpy(&poly_blocks[3], poly_data + poly_i + 48, 16);

            for (int poly_block_i = 0; poly_block_i < 4; ++poly_block_i) {
                const unsigned __int128 poly_n = poly_blocks[poly_block_i];

                acc0 += poly_n & mask65;
                acc1 += (poly_n >> 65) + pow63;

                acc1 += acc0 >> 65;
                acc0 &= mask65;

                unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
                unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;

                p1 += p0 >> 65;
                p0 &= mask65;

                p0 += (p1 >> 65) * 5;
                p1 &= mask65;

                acc1 = p1 + (p0 >> 65);
                acc0 = p0 & mask65;
            }
        }

        for (; poly_i + 16 <= poly_len; poly_i += 16) {
            unsigned __int128 poly_n;

            memcpy(&poly_n, poly_data + poly_i, 16);

            acc0 += poly_n & mask65;
            acc1 += (poly_n >> 65) + pow63;

            acc1 += acc0 >> 65;
            acc0 &= mask65;

            unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
            unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;

            p1 += p0 >> 65;
            p0 &= mask65;

            p0 += (p1 >> 65) * 5;
            p1 &= mask65;

            acc1 = p1 + (p0 >> 65);
            acc0 = p0 & mask65;
        }

        if (poly_i < poly_len) {
            uint8_t poly_block[16] = {0};
            unsigned __int128 poly_n;

            memcpy(poly_block, poly_data + poly_i, poly_len - poly_i);
            memcpy(&poly_n, poly_block, 16);

            acc0 += poly_n & mask65;
            acc1 += (poly_n >> 65) + pow63;

            acc1 += acc0 >> 65;
            acc0 &= mask65;

            unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
            unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;

            p1 += p0 >> 65;
            p0 &= mask65;

            p0 += (p1 >> 65) * 5;
            p1 &= mask65;

            acc1 = p1 + (p0 >> 65);
            acc0 = p0 & mask65;
        }
    }

    uint8_t len_block[16];
    unsigned __int128 poly_n;

    memcpy(len_block + 0, &aad_len, 8);
    memcpy(len_block + 8, &ptxt_size, 8);
    memcpy(&poly_n, len_block, 16);

    acc0 += poly_n & mask65;
    acc1 += (poly_n >> 65) + pow63;

    acc1 += acc0 >> 65;
    acc0 &= mask65;

    unsigned __int128 p0 = acc0 * pr0 + (acc1 * pr1) * 5;
    unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;

    p1 += p0 >> 65;
    p0 &= mask65;

    p0 += (p1 >> 65) * 5;
    p1 &= mask65;

    acc1 = p1 + (p0 >> 65);
    acc0 = p0 & mask65;

    unsigned __int128 h_lo = acc0 | (acc1 << 65);
    unsigned __int128 t = h_lo + 5;

    if ((acc1 >> 63) == 3 && t < h_lo) {
        h_lo = t;
    }

    h_lo += s;

    memcpy(out + ptxt_size, &h_lo, 16);
}

