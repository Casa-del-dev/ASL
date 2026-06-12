#include "chacha_poly1305.h"
// Inlined

#define CHACHA20_ROUNDS(s) do { \
    for (int round_i = 0; round_i < 10; ++round_i) { \
        (s)[0] += (s)[4];  (s)[12] ^= (s)[0];  (s)[12] = ((s)[12] << 16) | ((s)[12] >> 16); \
        (s)[8] += (s)[12]; (s)[4]  ^= (s)[8];  (s)[4]  = ((s)[4]  << 12) | ((s)[4]  >> 20); \
        (s)[0] += (s)[4];  (s)[12] ^= (s)[0];  (s)[12] = ((s)[12] << 8)  | ((s)[12] >> 24); \
        (s)[8] += (s)[12]; (s)[4]  ^= (s)[8];  (s)[4]  = ((s)[4]  << 7)  | ((s)[4]  >> 25); \
        \
        (s)[1] += (s)[5];  (s)[13] ^= (s)[1];  (s)[13] = ((s)[13] << 16) | ((s)[13] >> 16); \
        (s)[9] += (s)[13]; (s)[5]  ^= (s)[9];  (s)[5]  = ((s)[5]  << 12) | ((s)[5]  >> 20); \
        (s)[1] += (s)[5];  (s)[13] ^= (s)[1];  (s)[13] = ((s)[13] << 8)  | ((s)[13] >> 24); \
        (s)[9] += (s)[13]; (s)[5]  ^= (s)[9];  (s)[5]  = ((s)[5]  << 7)  | ((s)[5]  >> 25); \
        \
        (s)[2]  += (s)[6];  (s)[14] ^= (s)[2];  (s)[14] = ((s)[14] << 16) | ((s)[14] >> 16); \
        (s)[10] += (s)[14]; (s)[6]  ^= (s)[10]; (s)[6]  = ((s)[6]  << 12) | ((s)[6]  >> 20); \
        (s)[2]  += (s)[6];  (s)[14] ^= (s)[2];  (s)[14] = ((s)[14] << 8)  | ((s)[14] >> 24); \
        (s)[10] += (s)[14]; (s)[6]  ^= (s)[10]; (s)[6]  = ((s)[6]  << 7)  | ((s)[6]  >> 25); \
        \
        (s)[3]  += (s)[7];  (s)[15] ^= (s)[3];  (s)[15] = ((s)[15] << 16) | ((s)[15] >> 16); \
        (s)[11] += (s)[15]; (s)[7]  ^= (s)[11]; (s)[7]  = ((s)[7]  << 12) | ((s)[7]  >> 20); \
        (s)[3]  += (s)[7];  (s)[15] ^= (s)[3];  (s)[15] = ((s)[15] << 8)  | ((s)[15] >> 24); \
        (s)[11] += (s)[15]; (s)[7]  ^= (s)[11]; (s)[7]  = ((s)[7]  << 7)  | ((s)[7]  >> 25); \
        \
        (s)[0]  += (s)[5];  (s)[15] ^= (s)[0];  (s)[15] = ((s)[15] << 16) | ((s)[15] >> 16); \
        (s)[10] += (s)[15]; (s)[5]  ^= (s)[10]; (s)[5]  = ((s)[5]  << 12) | ((s)[5]  >> 20); \
        (s)[0]  += (s)[5];  (s)[15] ^= (s)[0];  (s)[15] = ((s)[15] << 8)  | ((s)[15] >> 24); \
        (s)[10] += (s)[15]; (s)[5]  ^= (s)[10]; (s)[5]  = ((s)[5]  << 7)  | ((s)[5]  >> 25); \
        \
        (s)[1]  += (s)[6];  (s)[12] ^= (s)[1];  (s)[12] = ((s)[12] << 16) | ((s)[12] >> 16); \
        (s)[11] += (s)[12]; (s)[6]  ^= (s)[11]; (s)[6]  = ((s)[6]  << 12) | ((s)[6]  >> 20); \
        (s)[1]  += (s)[6];  (s)[12] ^= (s)[1];  (s)[12] = ((s)[12] << 8)  | ((s)[12] >> 24); \
        (s)[11] += (s)[12]; (s)[6]  ^= (s)[11]; (s)[6]  = ((s)[6]  << 7)  | ((s)[6]  >> 25); \
        \
        (s)[2] += (s)[7]; (s)[13] ^= (s)[2]; (s)[13] = ((s)[13] << 16) | ((s)[13] >> 16); \
        (s)[8] += (s)[13]; (s)[7] ^= (s)[8]; (s)[7] = ((s)[7] << 12) | ((s)[7] >> 20); \
        (s)[2] += (s)[7]; (s)[13] ^= (s)[2]; (s)[13] = ((s)[13] << 8) | ((s)[13] >> 24); \
        (s)[8] += (s)[13]; (s)[7] ^= (s)[8]; (s)[7] = ((s)[7] << 7) | ((s)[7] >> 25); \
        \
        (s)[3] += (s)[4]; (s)[14] ^= (s)[3]; (s)[14] = ((s)[14] << 16) | ((s)[14] >> 16); \
        (s)[9] += (s)[14]; (s)[4] ^= (s)[9]; (s)[4] = ((s)[4] << 12) | ((s)[4] >> 20); \
        (s)[3] += (s)[4]; (s)[14] ^= (s)[3]; (s)[14] = ((s)[14] << 8) | ((s)[14] >> 24); \
        (s)[9] += (s)[14]; (s)[4] ^= (s)[9]; (s)[4] = ((s)[4] << 7) | ((s)[4] >> 25); \
    } \
} while (0)

extern int final_reduction_taken;   // used for benching!!
// TOTAL_WORK: 2161 + ceil(plaintext_size / 64) * 1789 + 2 * plaintext_size + 60 * (ceil(aad_len / 16) + ceil(ptxt_size / 16) + 1) +  3 only if (!!!)
// = 2 + 72 + 27 + 16 + 1610 + 32 + 128 + 72 + 27 + ceil(plaintext_size / 64) * 1789 + 2 * plaintext_size + 8 + 1 + 2 + 32 + 32 + 28 + 5 + 28 + 2 + 60 * (ceil(aad_len / 16) + ceil(ptxt_size / 16) + 1) + 56 * I[16 * (ceil(aad_len / 16) + ceil(ptxt_size / 16) + 1) % 16 != 0] + 3 + 2 + 3 only if (!!!) + 2 + 30

void chacha20_poly1305_aead_inlined(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, size_t aad_len, size_t ptxt_size, uint8_t *out) {
    // WORK: 2
    const unsigned __int128 mask65 = ((((unsigned __int128)1) << 65) - 1);

    uint32_t ctx_key[16];

    ctx_key[0] = 0x61707865;
    ctx_key[1] = 0x3320646e;
    ctx_key[2] = 0x79622d32;
    ctx_key[3] = 0x6b206574;

    // WORK: 72 = 8 + 8 * (2 + 6)
    for (int i = 0; i < 8; ++i) {
        const uint8_t *p = key + i * 4;
        ctx_key[4 + i] =
            (uint32_t)p[0] |
            ((uint32_t)p[1] << 8) |
            ((uint32_t)p[2] << 16) |
            ((uint32_t)p[3] << 24);
    }

    ctx_key[12] = 0;

    // WORK: 27 = 3 + 3 * (2 + 6)
    for (int i = 0; i < 3; ++i) {
        const uint8_t *p = nonce + i * 4;
        ctx_key[13 + i] =
            (uint32_t)p[0] |
            ((uint32_t)p[1] << 8) |
            ((uint32_t)p[2] << 16) |
            ((uint32_t)p[3] << 24);
    }

    uint8_t block0[64];
    uint32_t working_state[16];

    // WORK: 16
    for (int i = 0; i < 16; ++i) {
        working_state[i] = ctx_key[i];
    }

    // WORK: 1610 = 10 + 10 * 5 * 4 * 8
    CHACHA20_ROUNDS(working_state);

    // WORK: 32 = 16 * 2 
    for (int i = 0; i < 16; ++i) {
        working_state[i] += ctx_key[i];
    }

    // WORK: 128 = 16 + 16 * 7
    for (int i = 0; i < 16; ++i) {
        uint32_t x = working_state[i];
        block0[4 * i + 0] = (uint8_t)(x & 0xff);
        block0[4 * i + 1] = (uint8_t)((x >> 8) & 0xff);
        block0[4 * i + 2] = (uint8_t)((x >> 16) & 0xff);
        block0[4 * i + 3] = (uint8_t)((x >> 24) & 0xff);
    }

    uint32_t cipher[16];

    cipher[0] = 0x61707865;
    cipher[1] = 0x3320646e;
    cipher[2] = 0x79622d32;
    cipher[3] = 0x6b206574;
    cipher[12] = 1;

    // WORK: 72 = 8 + 8 * 2 + 8 * 6
    for (int i = 0; i < 8; ++i) {
        const uint8_t *p = key + i * 4;
        cipher[4 + i] =
            (uint32_t)p[0] |
            ((uint32_t)p[1] << 8) |
            ((uint32_t)p[2] << 16) |
            ((uint32_t)p[3] << 24);
    }

    // WORK: 27 = 3 + 3 * 2 + 3 * 6
    for (int i = 0; i < 3; ++i) {
        const uint8_t *p = nonce + i * 4;
        cipher[13 + i] =
            (uint32_t)p[0] |
            ((uint32_t)p[1] << 8) |
            ((uint32_t)p[2] << 16) |
            ((uint32_t)p[3] << 24);
    }

    size_t offset = 0;

    // WORK: ceil(plaintext_size / 64) * 1789 + 2 * plaintext_size = ceil(plaintext_size / 64) * (16 + 1610 + 32 + 128 + 1 + 2) + 2 * plaintext_size
    while (offset < ptxt_size) {
        uint32_t working_state[16];
        uint8_t keystream[64];

        // SUBwork: 16
        for (int i = 0; i < 16; ++i) {
            working_state[i] = cipher[i];
        }

        // SUBwork: 1610 = 10 + 10 * 5 * 4 * 8
        CHACHA20_ROUNDS(working_state);

        // SUBwork: 32 = 16 * 2
        for (int i = 0; i < 16; ++i) {
            working_state[i] += cipher[i];
        }

        // SUBwork: 128 = 16 + 16 *  7
        for (int i = 0; i < 16; ++i) {
            uint32_t x = working_state[i];
            keystream[4 * i + 0] = (uint8_t)(x & 0xff);
            keystream[4 * i + 1] = (uint8_t)((x >> 8) & 0xff);
            keystream[4 * i + 2] = (uint8_t)((x >> 16) & 0xff);
            keystream[4 * i + 3] = (uint8_t)((x >> 24) & 0xff);
        }

        // SUBwork: 1
        size_t remaining = ptxt_size - offset;
        size_t block_size = remaining < 64 ? remaining : 64;

        // SUBwork over all while-iterations: 2 * plaintext_size
        for (size_t i = 0; i < block_size; ++i) {
            out[offset + i] = plaintext[offset + i] ^ keystream[i];
        }

        // SUBwork: 2
        cipher[12]++;
        offset += block_size;
    }

    // WORK: 8
    size_t aad_padded_len = (aad_len + 15) & ~((size_t)15);
    size_t ptxt_padded_len = (ptxt_size + 15) & ~((size_t)15);
    size_t mac_data_len = aad_padded_len + ptxt_padded_len + 16;

    uint8_t *mac_data = calloc(1, mac_data_len);

    // WORK: 1
    memcpy(mac_data, aad, aad_len);
    memcpy(mac_data + aad_padded_len, out, ptxt_size);

    // WORK: 2
    uint8_t *len_ptr = mac_data + aad_padded_len + ptxt_padded_len;

    // WORK: 32 = 8 + 8 * 3
    for (size_t i = 0; i < 8; i++) {
        len_ptr[i] = (uint8_t)((aad_len >> (8 * i)) & 0xff);
    }

    // WORK: 32 = 8 + 8 * 3
    for (size_t i = 0; i < 8; i++) {
        len_ptr[8 + i] = (uint8_t)((ptxt_size >> (8 * i)) & 0xff);
    }

    uint8_t computed_tag[16] = {0};

    // WORK: 28 = 14 * 2
    uint64_t r_lo =
        (uint64_t)block0[0] |
        ((uint64_t)block0[1] << 8) |
        ((uint64_t)block0[2] << 16) |
        ((uint64_t)block0[3] << 24) |
        ((uint64_t)block0[4] << 32) |
        ((uint64_t)block0[5] << 40) |
        ((uint64_t)block0[6] << 48) |
        ((uint64_t)block0[7] << 56);

    uint64_t r_hi =
        (uint64_t)block0[8] |
        ((uint64_t)block0[9] << 8) |
        ((uint64_t)block0[10] << 16) |
        ((uint64_t)block0[11] << 24) |
        ((uint64_t)block0[12] << 32) |
        ((uint64_t)block0[13] << 40) |
        ((uint64_t)block0[14] << 48) |
        ((uint64_t)block0[15] << 56);

    // WORK: 5
    unsigned __int128 poly_r = ((unsigned __int128)r_hi << 64) | r_lo;
    poly_r &= ((unsigned __int128)0x0ffffffc0ffffffc << 64) | 0x0ffffffc0fffffff;

    // WORK: 28 = 14 * 2
    uint64_t s_lo =
        (uint64_t)block0[16] |
        ((uint64_t)block0[17] << 8) |
        ((uint64_t)block0[18] << 16) |
        ((uint64_t)block0[19] << 24) |
        ((uint64_t)block0[20] << 32) |
        ((uint64_t)block0[21] << 40) |
        ((uint64_t)block0[22] << 48) |
        ((uint64_t)block0[23] << 56);

    uint64_t s_hi =
        (uint64_t)block0[24] |
        ((uint64_t)block0[25] << 8) |
        ((uint64_t)block0[26] << 16) |
        ((uint64_t)block0[27] << 24) |
        ((uint64_t)block0[28] << 32) |
        ((uint64_t)block0[29] << 40) |
        ((uint64_t)block0[30] << 48) |
        ((uint64_t)block0[31] << 56);

    // WORK: 2
    unsigned __int128 poly_s = ((unsigned __int128)s_hi << 64) | s_lo;

    unsigned __int128 acc0 = 0;
    unsigned __int128 acc1 = 0;

    const uint8_t *poly_data = mac_data;
    size_t poly_len = mac_data_len;

    // WORK: 60 * (ceil(aad_len / 16) + ceil(ptxt_size / 16) + 1) = (ceil(aad_len / 16) + ceil(ptxt_size / 16) + 1) * (28 + 13 + 5 + 14)
    while (poly_len >= 16) {

        // SUBwork:  28 = 14 * 2
        uint64_t lo =
            (uint64_t)poly_data[0] |
            ((uint64_t)poly_data[1] << 8) |
            ((uint64_t)poly_data[2] << 16) |
            ((uint64_t)poly_data[3] << 24) |
            ((uint64_t)poly_data[4] << 32) |
            ((uint64_t)poly_data[5] << 40) |
            ((uint64_t)poly_data[6] << 48) |
            ((uint64_t)poly_data[7] << 56);

        uint64_t hi =
            (uint64_t)poly_data[8] |
            ((uint64_t)poly_data[9] << 8) |
            ((uint64_t)poly_data[10] << 16) |
            ((uint64_t)poly_data[11] << 24) |
            ((uint64_t)poly_data[12] << 32) |
            ((uint64_t)poly_data[13] << 40) |
            ((uint64_t)poly_data[14] << 48) |
            ((uint64_t)poly_data[15] << 56);

        // SUBwork: 13
        unsigned __int128 n = ((unsigned __int128)hi << 64) | lo;

        unsigned __int128 m0 = n & mask65;
        unsigned __int128 m1 = n >> 65;

        m1 += ((unsigned __int128)1 << 63);

        acc0 += m0;
        acc1 += m1;

        acc1 += acc0 >> 65;
        acc0 &= mask65;

        unsigned __int128 pr0 = poly_r & mask65;
        unsigned __int128 pr1 = poly_r >> 65;

        // SUBwork: 5
        unsigned __int128 p0 = acc0 * pr0;
        unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
        unsigned __int128 p2 = acc1 * pr1;

        // SUBwork: 14
        p0 += p2 * 5;

        p1 += p0 >> 65;
        p0 &= mask65;

        p0 += (p1 >> 65) * 5;
        p1 &= mask65;

        acc1 = p1 + (p0 >> 65);
        acc0 = p0 & mask65;

        poly_data += 16;
        poly_len -= 16;
    }

    // WORK: 56 * I[16 * (ceil(aad_len / 16) + ceil(ptxt_size / 16) + 1) % 16 != 0] = (28 + 9 + 19) * I[16 * (ceil(aad_len / 16) + ceil(ptxt_size / 16) + 1) % 16 != 0]
    if (poly_len > 0) {
        uint8_t block[16] = {0};

        memcpy(block, poly_data, poly_len);
        block[poly_len] = 1;

        // SUBwork: 28 = 14 * 2
        uint64_t lo =
            (uint64_t)block[0] |
            ((uint64_t)block[1] << 8) |
            ((uint64_t)block[2] << 16) |
            ((uint64_t)block[3] << 24) |
            ((uint64_t)block[4] << 32) |
            ((uint64_t)block[5] << 40) |
            ((uint64_t)block[6] << 48) |
            ((uint64_t)block[7] << 56);

        uint64_t hi =
            (uint64_t)block[8] |
            ((uint64_t)block[9] << 8) |
            ((uint64_t)block[10] << 16) |
            ((uint64_t)block[11] << 24) |
            ((uint64_t)block[12] << 32) |
            ((uint64_t)block[13] << 40) |
            ((uint64_t)block[14] << 48) |
            ((uint64_t)block[15] << 56);

        // SUBwork: 9
        unsigned __int128 n = ((unsigned __int128)hi << 64) | lo;

        unsigned __int128 m0 = n & mask65;
        unsigned __int128 m1 = n >> 65;

        acc0 += m0;
        acc1 += m1;

        acc1 += acc0 >> 65;
        acc0 &= mask65;

        // SUBwork: 19
        unsigned __int128 pr0 = poly_r & mask65;
        unsigned __int128 pr1 = poly_r >> 65;

        unsigned __int128 p0 = acc0 * pr0;
        unsigned __int128 p1 = acc0 * pr1 + acc1 * pr0;
        unsigned __int128 p2 = acc1 * pr1;

        p0 += p2 * 5;

        p1 += p0 >> 65;
        p0 &= mask65;

        p0 += (p1 >> 65) * 5;
        p1 &= mask65;

        acc1 = p1 + (p0 >> 65);
        acc0 = p0 & mask65;
    }

    unsigned __int128 h0 = acc0;
    unsigned __int128 h1 = acc1;

    // WORK: 3
    unsigned __int128 h_lo = h0 | (h1 << 65);
    unsigned __int128 h_hi = h1 >> 63;

    // WORK: 2
    unsigned __int128 t = h_lo + 5;
    uint32_t tc = (uint32_t)h_hi + (t < h_lo ? 1u : 0u);

    // WORK: 3 only if H >= 2^130 - 5
    // where H = h_lo + 2^128 * h_hi before the final conditional reduction.
    if (tc >> 2) {
        final_reduction_taken = 1;  // used for benching!!
        h_lo = t;
        h_hi = tc & 3;
    }

    // WORK: 2
    h_lo += poly_s;

    uint64_t tag_lo = (uint64_t)h_lo;
    uint64_t tag_hi = (uint64_t)(h_lo >> 64);

    // WORK: 30 = 15 * 2
    computed_tag[0]  = (uint8_t)(tag_lo & 0xff);
    computed_tag[1]  = (uint8_t)((tag_lo >> 8) & 0xff);
    computed_tag[2]  = (uint8_t)((tag_lo >> 16) & 0xff);
    computed_tag[3]  = (uint8_t)((tag_lo >> 24) & 0xff);
    computed_tag[4]  = (uint8_t)((tag_lo >> 32) & 0xff);
    computed_tag[5]  = (uint8_t)((tag_lo >> 40) & 0xff);
    computed_tag[6]  = (uint8_t)((tag_lo >> 48) & 0xff);
    computed_tag[7]  = (uint8_t)((tag_lo >> 56) & 0xff);

    computed_tag[8]  = (uint8_t)(tag_hi & 0xff);
    computed_tag[9]  = (uint8_t)((tag_hi >> 8) & 0xff);
    computed_tag[10] = (uint8_t)((tag_hi >> 16) & 0xff);
    computed_tag[11] = (uint8_t)((tag_hi >> 24) & 0xff);
    computed_tag[12] = (uint8_t)((tag_hi >> 32) & 0xff);
    computed_tag[13] = (uint8_t)((tag_hi >> 40) & 0xff);
    computed_tag[14] = (uint8_t)((tag_hi >> 48) & 0xff);
    computed_tag[15] = (uint8_t)((tag_hi >> 56) & 0xff);

    memcpy(out + ptxt_size, computed_tag, 16);

    free(mac_data);
}
