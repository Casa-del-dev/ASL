#include "chacha_poly1305.h"
#include <openssl/evp.h>

void chacha20_poly1305_aead_openssl(
    const uint8_t *plaintext, 
    const uint8_t key[32], 
    const uint8_t nonce[12],
    const uint8_t *aad, 
    size_t aad_len, 
    size_t ptxt_size, 
    uint8_t *out
) {
    EVP_CIPHER_CTX *ctx = EVP_CIPHER_CTX_new();
    int len;
    int ciphertext_len;

    // Initialize the encryption operation with ChaCha20-Poly1305
    EVP_EncryptInit_ex(ctx, EVP_chacha20_poly1305(), NULL, key, nonce);

    // Provide Additional Authenticated Data (AAD)
    EVP_EncryptUpdate(ctx, NULL, &len, aad, aad_len);

    // Provide the message to be encrypted
    EVP_EncryptUpdate(ctx, out, &len, plaintext, ptxt_size);
    ciphertext_len = len;

    // Finalize the encryption (no more ciphertext bytes are written for ChaCha20-Poly1305)
    EVP_EncryptFinal_ex(ctx, out + ciphertext_len, &len);
    ciphertext_len += len;

    // Retrieve the 16-byte authentication tag and append it to the output
    EVP_CIPHER_CTX_ctrl(ctx, EVP_CTRL_AEAD_GET_TAG, 16, out + ptxt_size);

    // Clean up
    EVP_CIPHER_CTX_free(ctx);
}