#include "chacha_poly1305.h"
#include <immintrin.h>
// IM using AVX2 intrinsics for this implementation, as specified by the CMakeLists.txt flags

/*
1. Code motion: moved loop-invariant Poly1305 constants outside the loop.
2. Scalar replacement: kept reused state and accumulator values in local variables.
3. Reduced instruction count: replaced manual byte packing/unpacking with memcpy.
4. Wider scalar operations: processed full ChaCha20 blocks as 32-bit words instead of bytes.
5. Reduced temporary memory: avoided unnecessary byte buffers where possible.
6. Loop simplification: removed unnecessary partial-block handling after padding.
*/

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

void chacha20_poly1305_aead_intrinsics(const uint8_t *plaintext, const uint8_t key[32], const uint8_t nonce[12], const uint8_t *aad, const uint64_t aad_len, const uint64_t ptxt_size, uint8_t *out) {
    // CHACHA20 Encryption
    uint32_t cipher[16];
    cipher[0] = 0x61707865;
    cipher[1] = 0x3320646e;
    cipher[2] = 0x79622d32;
    cipher[3] = 0x6b206574;
    memcpy(cipher + 4, key, 32);
    cipher[12] = 1;
    memcpy(cipher + 13, nonce, 12);

    uint32_t working_state[16];
    const int remainder = ptxt_size & 63u;
    const uint64_t cycles = ptxt_size - remainder;
    uint64_t offset = 0;

    /* Full 64-byte blocks */
    const uint32_t *plaintext_32 = (const uint32_t *)plaintext;
    for (; offset < cycles; offset += 64) {
        memcpy(working_state, cipher, 64);

        CHACHA20_ROUNDS(working_state);

        for (int i = 0; i < 16; ++i) {
            working_state[i] += cipher[i];
            working_state[i] ^= plaintext_32[(offset >> 2) + i];
        }

        memcpy(out + offset, working_state, 64);

        cipher[12]++;
    }

    /* Final partial block */
    if (remainder) {
        memcpy(working_state, cipher, 64);

        CHACHA20_ROUNDS(working_state);

        for (int i = 0; i < 16; ++i) {
            working_state[i] += cipher[i];
        }

        const uint8_t *keystream = (const uint8_t *)working_state;

        for (int i = 0; i < remainder; ++i) {
            out[offset + i] = plaintext[offset + i] ^ keystream[i];
        }
    }
    
    // POLY1305 MAC Generation

    const uint64_t aad_padded_len  = (aad_len + 15) & ~15ULL; //round up to next multiple of 16
    const uint64_t ptxt_padded_len = (ptxt_size + 15) & ~15ULL;
    uint64_t mac_data_len = aad_padded_len + ptxt_padded_len + 16;

    uint8_t *mac_data = calloc(1, mac_data_len);
    memcpy(mac_data, aad, aad_len); //aad
    memcpy(mac_data + aad_padded_len, out, ptxt_size); //ciphertext
    memcpy(mac_data + aad_padded_len + ptxt_padded_len, &aad_len, 8); //aad_len
    memcpy(mac_data + aad_padded_len + ptxt_padded_len + 8, &ptxt_size, 8); //ptxt_len

    // Key Generation
    memcpy(working_state, cipher, 64);
    working_state[12] = 0;

    CHACHA20_ROUNDS(working_state);

    for (int i = 0; i < 8; ++i) {
        working_state[i] += cipher[i];
    }

    unsigned __int128 r, s;
    memcpy(&r, working_state, 16);
    r &= ((unsigned __int128)0x0ffffffc0ffffffc << 64) | 0x0ffffffc0fffffff;
    memcpy(&s, working_state + 4, 16);

    const unsigned __int128 mask65 = (((unsigned __int128)1 << 65) - 1);
    const unsigned __int128 pow63  = ((unsigned __int128)1 << 63);

    const unsigned __int128 p_low    = r & mask65;
    const unsigned __int128 p_high   = r >> 65;
    const unsigned __int128 p_high_5 = p_high * 5;

    unsigned __int128 acc_low  = 0;
    unsigned __int128 acc_high = 0;
    unsigned __int128 n;

    for (uint64_t i = 0; i < mac_data_len; i += 16) {
        memcpy(&n, mac_data + i, 16);

        const unsigned __int128 n_low  = n & mask65;
        const unsigned __int128 n_high = (n >> 65) + pow63;

        acc_low += n_low;
        acc_high += n_high;

        acc_high += acc_low >> 65;
        acc_low &= mask65;

        unsigned __int128 q_low = acc_low * p_low + acc_high * p_high_5;
        unsigned __int128 q_high = acc_low * p_high + acc_high * p_low;

        //add overflow
        q_high += q_low >> 65;
        q_low &= mask65;
        
        //add carry
        q_low += (q_high >> 65) * 5;
        q_high &= mask65;

        //add overflow again and reduce
        acc_high = q_high + (q_low >> 65);
        acc_low  = q_low & mask65;
    }

    unsigned __int128 h_lo = acc_low | (acc_high << 65);
    unsigned __int128 t = h_lo + 5;

    if ((acc_high >> 63) == 3 && t < h_lo) {
        h_lo = t;
    }

    h_lo += s;

    memcpy(out + ptxt_size, &h_lo, 16);

    free(mac_data);
}
