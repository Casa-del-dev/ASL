#include "chacha_poly1305.h"

void chacha20_poly1305_aead_baseline(
    const uint8_t *plaintext,
    const uint8_t key[32],
    const uint8_t nonce[12],
    const uint8_t *aad,
    size_t aad_len,
    size_t ptxt_size,
    uint8_t *out
) {
    /* 1. Poly1305 one-time key generation */
    uint8_t encrypted_nonce[64];
    ChaCha20Baseline ctx_key;
    chacha20_baseline_init(&ctx_key, key, nonce, 0);
    chacha20_block(&ctx_key, encrypted_nonce);
    
    /* 2. Encrypt plaintext */
    chacha20_baseline(plaintext, key, nonce, ptxt_size, out);
    
    /* 3. Build MAC input */
    size_t aad_padded_len = (aad_len + 15) & ~((size_t)15);
    size_t ptxt_padded_len = (ptxt_size + 15) & ~((size_t)15);
    size_t mac_data_len = aad_padded_len + ptxt_padded_len + 16;
    uint8_t *mac_data = calloc(1, mac_data_len);

    memcpy(mac_data, aad, aad_len);
    memcpy(mac_data + aad_padded_len, out, ptxt_size);
    memcpy(&mac_data[aad_padded_len + ptxt_padded_len], &aad_len, 8);
    memcpy(&mac_data[aad_padded_len + ptxt_padded_len + 8], &ptxt_size, 8);

    /* 4. Compute Tag */
    poly1305_baseline(mac_data, encrypted_nonce, mac_data_len, out + ptxt_size);
    free(mac_data);
}