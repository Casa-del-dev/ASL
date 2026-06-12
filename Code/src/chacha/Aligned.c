#include "chacha20.h"
#include <immintrin.h>
#include <string.h>
#include <stdio.h>

//static void dump_state_128(const char *label, __m128i v) {
//    uint32_t lanes[4];
//    _mm_storeu_si128((__m128i *)lanes, v);
//    printf("%s: %08x %08x %08x %08x\n", label, lanes[0], lanes[1], lanes[2], lanes[3]);
//}

//Requires 32 byte alignment and padding

#define SHUFFLE1 57
#define SHUFFLE2 147
#define SHUFFLE3 78

static inline void chacha20_2block(const __m256i a_base, const __m256i b_base, const __m256i c_base, const __m256i d_base, __m256i *ab_lo, __m256i *cd_lo, __m256i *ab_hi, __m256i *cd_hi) {
    __m256i a = a_base;
    __m256i b = b_base;
    __m256i c = c_base;
    __m256i d = d_base;

    for (int round = 0; round < 10; ++round) {
        a = _mm256_add_epi32(a, b);

        d = _mm256_xor_si256(d, a);
        d = _mm256_or_si256(_mm256_slli_epi32(d, 16), _mm256_srli_epi32(d, 16));

        c = _mm256_add_epi32(c, d);

        b = _mm256_xor_si256(b, c);
        b = _mm256_or_si256(_mm256_slli_epi32(b, 12), _mm256_srli_epi32(b, 20));

        a = _mm256_add_epi32(a, b);

        d = _mm256_xor_si256(d, a);
        d = _mm256_or_si256(_mm256_slli_epi32(d, 8), _mm256_srli_epi32(d, 24));

        c = _mm256_add_epi32(c, d);

        b = _mm256_xor_si256(b, c);
        b = _mm256_or_si256(_mm256_slli_epi32(b, 7), _mm256_srli_epi32(b, 25));
        b = _mm256_shuffle_epi32(b, SHUFFLE1);

        a = _mm256_add_epi32(a, b);

        d = _mm256_shuffle_epi32(d, SHUFFLE2);
        d = _mm256_xor_si256(d, a);
        d = _mm256_or_si256(_mm256_slli_epi32(d, 16), _mm256_srli_epi32(d, 16));

        c = _mm256_shuffle_epi32(c, SHUFFLE3);
        c = _mm256_add_epi32(c, d);

        b = _mm256_xor_si256(b, c);
        b = _mm256_or_si256(_mm256_slli_epi32(b, 12), _mm256_srli_epi32(b, 20));

        a = _mm256_add_epi32(a, b);

        d = _mm256_xor_si256(d, a);
        d = _mm256_or_si256(_mm256_slli_epi32(d, 8), _mm256_srli_epi32(d, 24));

        c = _mm256_add_epi32(c, d);

        b = _mm256_xor_si256(b, c);
        b = _mm256_or_si256(_mm256_slli_epi32(b, 7), _mm256_srli_epi32(b, 25));
        b = _mm256_shuffle_epi32(b, SHUFFLE2);

        c = _mm256_shuffle_epi32(c, SHUFFLE3);

        d = _mm256_shuffle_epi32(d, SHUFFLE1);
    }

    a = _mm256_add_epi32(a, a_base);
    b = _mm256_add_epi32(b, b_base);
    c = _mm256_add_epi32(c, c_base);
    d = _mm256_add_epi32(d, d_base);

    *ab_lo = _mm256_permute2x128_si256(a, b, 0x20);
    *cd_lo = _mm256_permute2x128_si256(c, d, 0x20);
    *ab_hi = _mm256_permute2x128_si256(a, b, 0x31);
    *cd_hi = _mm256_permute2x128_si256(c, d, 0x31);
}

void chacha20_aligned(const uint8_t * restrict plaintext, const uint8_t key[32], const uint8_t nonce[12], size_t ptxt_size, uint8_t * restrict out) {
    const uint32_t *k = (const uint32_t *)key;
    const uint32_t *n = (const uint32_t *)nonce;

    const __m256i a_base = _mm256_setr_epi32(
        0x61707865, 0x3320646e, 0x79622d32, 0x6b206574,
        0x61707865, 0x3320646e, 0x79622d32, 0x6b206574
    );

    const __m256i b_base = _mm256_setr_epi32(
        k[0], k[1], k[2], k[3],
        k[0], k[1], k[2], k[3]
    );

    const __m256i c_base = _mm256_setr_epi32(
        k[4], k[5], k[6], k[7],
        k[4], k[5], k[6], k[7]
    );

    __m256i d_base = _mm256_setr_epi32(
        1, n[0], n[1], n[2],
        2, n[0], n[1], n[2]
    );

    const __m256i add_two = _mm256_setr_epi32(2, 0, 0, 0, 2, 0, 0, 0);
    const size_t rounded_up = (ptxt_size + 31) & ~(size_t)31;
    size_t i = 0;
    
    __m256i ab_lo, cd_lo, ab_hi, cd_hi;
    for (; i < rounded_up; i += 128) {
        chacha20_2block(a_base, b_base, c_base, d_base, &ab_lo, &cd_lo, &ab_hi, &cd_hi);

        ab_lo = _mm256_xor_si256(ab_lo, _mm256_load_si256((const __m256i *)(plaintext + i)));
        cd_lo = _mm256_xor_si256(cd_lo, _mm256_load_si256((const __m256i *)(plaintext + i + 32)));
        ab_hi = _mm256_xor_si256(ab_hi, _mm256_load_si256((const __m256i *)(plaintext + i + 64)));
        cd_hi = _mm256_xor_si256(cd_hi, _mm256_load_si256((const __m256i *)(plaintext + i + 96)));

        _mm256_store_si256((__m256i *)(out + i), ab_lo);
        _mm256_store_si256((__m256i *)(out + i + 32), cd_lo);
        _mm256_store_si256((__m256i *)(out + i + 64), ab_hi);
        _mm256_store_si256((__m256i *)(out + i + 96), cd_hi);

        d_base = _mm256_add_epi32(d_base, add_two);
    }

    if (i != rounded_up) {

        chacha20_2block(a_base, b_base, c_base, d_base, &ab_lo, &cd_lo, &ab_hi, &cd_hi);

        
        ab_lo = _mm256_xor_si256(ab_lo, _mm256_load_si256((const __m256i *)(plaintext + i)));
        _mm256_store_si256((__m256i *)(out + i), ab_lo);
        i += 32;

        if (i == rounded_up) return;

        cd_lo = _mm256_xor_si256(cd_lo, _mm256_load_si256((const __m256i *)(plaintext + i)));
        _mm256_store_si256((__m256i *)(out + i), cd_lo);
        i += 32;

        if (i == rounded_up) return;

        ab_hi = _mm256_xor_si256(ab_hi, _mm256_load_si256((const __m256i *)(plaintext + i)));
        _mm256_store_si256((__m256i *)(out + i), ab_hi);
    }

}
