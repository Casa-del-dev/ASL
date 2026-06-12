#include <stdio.h>
#include <string.h>

#include "chacha20.h"
#include "poly1305.h"
#include "poly350.h"
#include "chacha_poly1305.h"
#include "chacha_poly350.h"

    // =========================
    // ChaCha20 test vector
    // =========================

static const uint8_t CHACHA_KEY[32] = {
    0x00,0x01,0x02,0x03,0x04,0x05,0x06,0x07,
    0x08,0x09,0x0a,0x0b,0x0c,0x0d,0x0e,0x0f,
    0x10,0x11,0x12,0x13,0x14,0x15,0x16,0x17,
    0x18,0x19,0x1a,0x1b,0x1c,0x1d,0x1e,0x1f
};

static const uint8_t CHACHA_NONCE[12] = {
    0x00,0x00,0x00,0x00,
    0x00,0x00,0x00,0x4a,
    0x00,0x00,0x00,0x00
};

static alignas(32) uint8_t CHACHA_PLAINTEXT[114] = {
    0x4c,0x61,0x64,0x69,0x65,0x73,0x20,0x61,
    0x6e,0x64,0x20,0x47,0x65,0x6e,0x74,0x6c,
    0x65,0x6d,0x65,0x6e,0x20,0x6f,0x66,0x20,
    0x74,0x68,0x65,0x20,0x63,0x6c,0x61,0x73,
    0x73,0x20,0x6f,0x66,0x20,0x27,0x39,0x39,
    0x3a,0x20,0x49,0x66,0x20,0x49,0x20,0x63,
    0x6f,0x75,0x6c,0x64,0x20,0x6f,0x66,0x66,
    0x65,0x72,0x20,0x79,0x6f,0x75,0x20,0x6f,
    0x6e,0x6c,0x79,0x20,0x6f,0x6e,0x65,0x20,
    0x74,0x69,0x70,0x20,0x66,0x6f,0x72,0x20,
    0x74,0x68,0x65,0x20,0x66,0x75,0x74,0x75,
    0x72,0x65,0x2c,0x20,0x73,0x75,0x6e,0x73,
    0x63,0x72,0x65,0x65,0x6e,0x20,0x77,0x6f,
    0x75,0x6c,0x64,0x20,0x62,0x65,0x20,0x69,
    0x74,0x2e
};

static const uint8_t CHACHA_EXPECTED_CIPHERTEXT[114] = {
    0x6e,0x2e,0x35,0x9a,0x25,0x68,0xf9,0x80,
    0x41,0xba,0x07,0x28,0xdd,0x0d,0x69,0x81,
    0xe9,0x7e,0x7a,0xec,0x1d,0x43,0x60,0xc2,
    0x0a,0x27,0xaf,0xcc,0xfd,0x9f,0xae,0x0b,
    0xf9,0x1b,0x65,0xc5,0x52,0x47,0x33,0xab,
    0x8f,0x59,0x3d,0xab,0xcd,0x62,0xb3,0x57,
    0x16,0x39,0xd6,0x24,0xe6,0x51,0x52,0xab,
    0x8f,0x53,0x0c,0x35,0x9f,0x08,0x61,0xd8,
    0x07,0xca,0x0d,0xbf,0x50,0x0d,0x6a,0x61,
    0x56,0xa3,0x8e,0x08,0x8a,0x22,0xb6,0x5e,
    0x52,0xbc,0x51,0x4d,0x16,0xcc,0xf8,0x06,
    0x81,0x8c,0xe9,0x1a,0xb7,0x79,0x37,0x36,
    0x5a,0xf9,0x0b,0xbf,0x74,0xa3,0x5b,0xe6,
    0xb4,0x0b,0x8e,0xed,0xf2,0x78,0x5e,0x42,
    0x87,0x4d
};

    // =========================
    // Poly1305 test vector
    // =========================

static const uint8_t POLY1305_KEY[32] = {
    0x85, 0xd6, 0xbe, 0x78, 0x57, 0x55, 0x6d, 0x33,
    0x7f, 0x44, 0x52, 0xfe, 0x42, 0xd5, 0x06, 0xa8,
    0x01, 0x03, 0x80, 0x8a, 0xfb, 0x0d, 0xb2, 0xfd,
    0x4a, 0xbf, 0xf6, 0xaf, 0x41, 0x49, 0xf5, 0x1b
};

static const uint8_t POLY1305_MESSAGE[34] = {
    0x43, 0x72, 0x79, 0x70, 0x74, 0x6f, 0x67, 0x72,
    0x61, 0x70, 0x68, 0x69, 0x63, 0x20, 0x46, 0x6f,
    0x72, 0x75, 0x6d, 0x20, 0x52, 0x65, 0x73, 0x65,
    0x61, 0x72, 0x63, 0x68, 0x20, 0x47, 0x72, 0x6f,
    0x75, 0x70
};

static const uint8_t POLY1305_EXPECTED_TAG[16] = {
    0xa8, 0x06, 0x1d, 0xc1, 0x30, 0x51, 0x36, 0xc6,
    0xc2, 0x2b, 0x8b, 0xaf, 0x0c, 0x01, 0x27, 0xa9
};

    // =========================
    // Poly350 test vector
    // =========================

static const uint8_t POLY350_KEY[32] = {
    0x85, 0xd6, 0xbe, 0x78, 0x57, 0x55, 0x6d, 0x33,
    0x7f, 0x44, 0x52, 0xfe, 0x42, 0xd5, 0x06, 0xa8,
    0x01, 0x03, 0x80, 0x8a, 0xfb, 0x0d, 0xb2, 0xfd,
    0x4a, 0xbf, 0xf6, 0xaf, 0x41, 0x49, 0xf5, 0x1b
};

static const uint8_t POLY350_MESSAGE[34] = {
    0x43, 0x72, 0x79, 0x70, 0x74, 0x6f, 0x67, 0x72,
    0x61, 0x70, 0x68, 0x69, 0x63, 0x20, 0x46, 0x6f,
    0x72, 0x75, 0x6d, 0x20, 0x52, 0x65, 0x73, 0x65,
    0x61, 0x72, 0x63, 0x68, 0x20, 0x47, 0x72, 0x6f,
    0x75, 0x70
};

static const uint8_t POLY350_EXPECTED_TAG[16] = {
    0x6f, 0x76, 0x19, 0x05, 0xde, 0xc3, 0x24, 0x62,
    0x50, 0x18, 0x65, 0x55, 0xe8, 0x0a, 0x9e, 0x5f
};

    // ===================================
    // AEAD ChaCha20-Poly1305 test vector
    // ===================================

static const uint8_t AEAD_KEY[32] = {
    0x80,0x81,0x82,0x83,0x84,0x85,0x86,0x87,
    0x88,0x89,0x8a,0x8b,0x8c,0x8d,0x8e,0x8f,
    0x90,0x91,0x92,0x93,0x94,0x95,0x96,0x97,
    0x98,0x99,0x9a,0x9b,0x9c,0x9d,0x9e,0x9f
};

static const uint8_t AEAD_NONCE[12] = {
    0x07,0x00,0x00,0x00,
    0x40,0x41,0x42,0x43,
    0x44,0x45,0x46,0x47
};

static const uint8_t AEAD_AAD[12] = {
    0x50,0x51,0x52,0x53,
    0xc0,0xc1,0xc2,0xc3,
    0xc4,0xc5,0xc6,0xc7
};

static alignas(32) const uint8_t AEAD_PLAINTEXT[130] = {
    0x00,0x01,0x02,0x03,0x04,0x05,0x06,0x07,
    0x08,0x09,0x0a,0x0b,0x0c,0x0d,0x0e,0x0f,
    0x10,0x11,0x12,0x13,0x14,0x15,0x16,0x17,
    0x18,0x19,0x1a,0x1b,0x1c,0x1d,0x1e,0x1f,
    0x20,0x21,0x22,0x23,0x24,0x25,0x26,0x27,
    0x28,0x29,0x2a,0x2b,0x2c,0x2d,0x2e,0x2f,
    0x30,0x31,0x32,0x33,0x34,0x35,0x36,0x37,
    0x38,0x39,0x3a,0x3b,0x3c,0x3d,0x3e,0x3f,
    0x40,0x41,0x42,0x43,0x44,0x45,0x46,0x47,
    0x48,0x49,0x4a,0x4b,0x4c,0x4d,0x4e,0x4f,
    0x50,0x51,0x52,0x53,0x54,0x55,0x56,0x57,
    0x58,0x59,0x5a,0x5b,0x5c,0x5d,0x5e,0x5f,
    0x60,0x61,0x62,0x63,0x64,0x65,0x66,0x67,
    0x68,0x69,0x6a,0x6b,0x6c,0x6d,0x6e,0x6f,
    0x70,0x71,0x72,0x73,0x74,0x75,0x76,0x77,
    0x78,0x79,0x7a,0x7b,0x7c,0x7d,0x7e,0x7f,
    0x80,0x81
};

static const uint8_t AEAD_POLY1305_EXPECTED_TAG[16] = {
    0x94,0x95,0x58,0xd3,0xf6,0x10,0xe6,0x78,
    0x07,0x54,0x61,0x06,0x8b,0x3f,0x2c,0x93
};

static const uint8_t AEAD_POLY350_EXPECTED_TAG [16] = {
    0x85, 0xbc, 0xf9, 0x7c, 0x9e, 0xc8, 0x26, 0xcf, 
    0x79, 0x16, 0x07, 0x17, 0x3a, 0x41, 0xc3, 0x56
};

static const uint8_t AEAD_EXPECTED_CIPHERTEXT[130] = {
0x9f,0x7a,0xeb,0x5e,0x05,0xf8,0x46,0xbd,
    0x1d,0xeb,0x85,0xf0,0x3a,0x8c,0x04,0xa1,
    0xd1,0xd1,0x9a,0x2c,0x1d,0x14,0x78,0xc9,
    0xc5,0x93,0xca,0x9c,0x49,0x9f,0x1d,0xba,
    0x6e,0xbf,0xe9,0x1b,0x88,0xab,0x78,0x0c,
    0x90,0xf3,0x98,0x24,0xd6,0xf6,0x7c,0xc7,
    0x45,0x35,0x80,0x5d,0x8a,0x5c,0x5b,0x78,
    0x58,0x9d,0xbf,0xf4,0x2d,0x85,0x25,0x66,
    0xbc,0xf0,0x86,0x1c,0x06,0x5c,0xa8,0xeb,
    0xa4,0x23,0x94,0x88,0x02,0x2b,0x27,0x37,
    0xde,0x8a,0x13,0x97,0xc8,0xf6,0x57,0xb6,
    0x7f,0xb9,0xf6,0xf0,0x67,0x19,0xe7,0x90,
    0x3c,0xe7,0xd9,0xf6,0x84,0x0e,0x6b,0x95,
    0xf8,0x73,0xdc,0x2e,0x88,0xc6,0x88,0x4d,
    0x65,0x49,0x7e,0x70,0xba,0x40,0x1a,0xa0,
    0xde,0x0f,0x19,0x80,0xa1,0x92,0x81,0x1b,
    0xf5,0x75
};

static int check_bytes(const char *name, const uint8_t *got, const uint8_t *expected, size_t len) {
    int ok = memcmp(got, expected, len) == 0;
    printf("%s: %s\n", name, ok ? "OK" : "FAILED");
    return ok ? 0 : 1;
}

#define OUTPUT_SIZE 1024
int main(void) {
    int failures = 0;
    // should be large enough to hold the largest output (AEAD ciphertext + tag)
    alignas(32) uint8_t out[OUTPUT_SIZE];
    chacha20_baseline(CHACHA_PLAINTEXT, CHACHA_KEY, CHACHA_NONCE, sizeof(CHACHA_PLAINTEXT), out);
    failures += check_bytes("Baseline ChaCha20 test vector", out, CHACHA_EXPECTED_CIPHERTEXT, sizeof(CHACHA_EXPECTED_CIPHERTEXT));

    memset(out, 1, OUTPUT_SIZE);
    chacha20_intrinsics(CHACHA_PLAINTEXT, CHACHA_KEY, CHACHA_NONCE, sizeof(CHACHA_PLAINTEXT), out);
    failures += check_bytes("Intrinsics ChaCha20 test vector", out, CHACHA_EXPECTED_CIPHERTEXT, sizeof(CHACHA_EXPECTED_CIPHERTEXT));

    memset(out, 1, OUTPUT_SIZE);
    chacha20_aligned(CHACHA_PLAINTEXT, CHACHA_KEY, CHACHA_NONCE, sizeof(CHACHA_PLAINTEXT), out);
    failures += check_bytes("Aligned ChaCha20 test vector", out, CHACHA_EXPECTED_CIPHERTEXT, sizeof(CHACHA_EXPECTED_CIPHERTEXT));

    alignas(32) uint8_t long_plaintext[384];
    alignas(32) uint8_t expected_long[384];
    alignas(32) uint8_t got_long[384];
    for (size_t i = 0; i < sizeof(long_plaintext); ++i) {
        long_plaintext[i] = (uint8_t)(i * 13u + 7u);
    }
    chacha20_baseline(long_plaintext, CHACHA_KEY, CHACHA_NONCE, sizeof(long_plaintext), expected_long);
    chacha20_intrinsics(long_plaintext, CHACHA_KEY, CHACHA_NONCE, sizeof(long_plaintext), got_long);
    chacha20_aligned(long_plaintext, CHACHA_KEY, CHACHA_NONCE, sizeof(long_plaintext), got_long);
    failures += check_bytes("Intrinsics ChaCha20 multi-block", got_long, expected_long, sizeof(long_plaintext));

    alignas(32) uint8_t eight_lane_plaintext[1024];
    alignas(32) uint8_t expected_eight_lane[1024];
    alignas(32) uint8_t got_eight_lane[1024];
    for (size_t i = 0; i < sizeof(eight_lane_plaintext); ++i) {
        eight_lane_plaintext[i] = (uint8_t)(i * 17u + 11u);
    }
    chacha20_baseline(eight_lane_plaintext, CHACHA_KEY, CHACHA_NONCE, sizeof(eight_lane_plaintext), expected_eight_lane);
    chacha20_aligned8(eight_lane_plaintext, CHACHA_KEY, CHACHA_NONCE, sizeof(eight_lane_plaintext), got_eight_lane);
    failures += check_bytes("Aligned8 ChaCha20 multi-block", got_eight_lane, expected_eight_lane, sizeof(eight_lane_plaintext));

    memset(out, 1, OUTPUT_SIZE);
    poly1305_baseline(POLY1305_MESSAGE, POLY1305_KEY, sizeof(POLY1305_MESSAGE), out);
    failures += check_bytes("Baseline Poly1305 test vector", out, POLY1305_EXPECTED_TAG, sizeof(POLY1305_EXPECTED_TAG));

    memset(out, 1, OUTPUT_SIZE);
    poly1305_intrinsics(POLY1305_MESSAGE, POLY1305_KEY, sizeof(POLY1305_MESSAGE), out);
    failures += check_bytes("Intrinsics Poly1305 test vector", out, POLY1305_EXPECTED_TAG, sizeof(POLY1305_EXPECTED_TAG));

    memset(out, 1, OUTPUT_SIZE);
    poly350_baseline(POLY350_MESSAGE, POLY350_KEY, sizeof(POLY350_MESSAGE), out);
    failures += check_bytes("Baseline Poly350 test vector", out, POLY350_EXPECTED_TAG, sizeof(POLY350_EXPECTED_TAG));

    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly1305_aead_baseline(AEAD_PLAINTEXT, AEAD_KEY, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("\nAEAD ChaCha20-Poly1305_baseline ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly1305_baseline tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY1305_EXPECTED_TAG, sizeof(AEAD_POLY1305_EXPECTED_TAG));

    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly1305_aead_inlined(AEAD_PLAINTEXT, AEAD_KEY, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("AEAD ChaCha20-Poly1305_inlined ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly1305_inlined tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY1305_EXPECTED_TAG, sizeof(AEAD_POLY1305_EXPECTED_TAG));
    
    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly1305_aead_basic_opt(AEAD_PLAINTEXT, AEAD_KEY, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("AEAD ChaCha20-Poly1305_basic_opt ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly1305_basic_opt tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY1305_EXPECTED_TAG, sizeof(AEAD_POLY1305_EXPECTED_TAG));

    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly1305_aead_aliasing(AEAD_PLAINTEXT, AEAD_KEY, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("AEAD ChaCha20-Poly1305_aliasing ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly1305_aliasing tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY1305_EXPECTED_TAG, sizeof(AEAD_POLY1305_EXPECTED_TAG));

    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly1305_aead_adv_opt(AEAD_PLAINTEXT, AEAD_KEY, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("AEAD ChaCha20-Poly1305_adv_opt ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly1305_adv_opt tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY1305_EXPECTED_TAG, sizeof(AEAD_POLY1305_EXPECTED_TAG));

    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly1305_aead_best(AEAD_PLAINTEXT, AEAD_KEY, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("AEAD ChaCha20-Poly1305_best ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly1305_best tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY1305_EXPECTED_TAG, sizeof(AEAD_POLY1305_EXPECTED_TAG));

    chacha20_key_ctx ctx;
    chacha20_key_ctx_init(&ctx, AEAD_KEY);

    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly1305_aead_ctx_opt(AEAD_PLAINTEXT, &ctx, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("AEAD ChaCha20-Poly1305_ctx ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly1305_ctx tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY1305_EXPECTED_TAG, sizeof(AEAD_POLY1305_EXPECTED_TAG));

    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly1305_aead_mixed(AEAD_PLAINTEXT, &ctx, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("AEAD ChaCha20-Poly1305_mixed ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly1305_mixed tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY1305_EXPECTED_TAG, sizeof(AEAD_POLY1305_EXPECTED_TAG));

    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly1305_aead_chunked(AEAD_PLAINTEXT, &ctx, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("AEAD ChaCha20-Poly1305_chunked ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly1305_chunked tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY1305_EXPECTED_TAG, sizeof(AEAD_POLY1305_EXPECTED_TAG));

    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly1305_aead_intrinsics(AEAD_PLAINTEXT, AEAD_KEY, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("AEAD ChaCha20-Poly1305_intrinsics ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly1305_intrinsics tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY1305_EXPECTED_TAG, sizeof(AEAD_POLY1305_EXPECTED_TAG));

    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly1305_aead_opt_intrinsics(AEAD_PLAINTEXT, AEAD_KEY, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("AEAD ChaCha20-Poly1305_opt_intrinsics ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly1305_opt_intrinsics tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY1305_EXPECTED_TAG, sizeof(AEAD_POLY1305_EXPECTED_TAG));

    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly1305_aead_AVX512(AEAD_PLAINTEXT, AEAD_KEY, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("AEAD ChaCha20-Poly1305_AVX512 ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly1305_AVX512 tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY1305_EXPECTED_TAG, sizeof(AEAD_POLY1305_EXPECTED_TAG));

    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly1305_aead_4blocks(AEAD_PLAINTEXT, AEAD_KEY, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("AEAD ChaCha20-Poly1305_4blocks ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly1305_4blocks tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY1305_EXPECTED_TAG, sizeof(AEAD_POLY1305_EXPECTED_TAG));

    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly1305_aead_openssl(AEAD_PLAINTEXT, AEAD_KEY, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("AEAD ChaCha20-Poly1305_OpenSSL ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly1305_OpenSSL tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY1305_EXPECTED_TAG, sizeof(AEAD_POLY1305_EXPECTED_TAG));

    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly350_aead_baseline(AEAD_PLAINTEXT, AEAD_KEY, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("\nAEAD ChaCha20-Poly350_baseline ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly350_baseline tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY350_EXPECTED_TAG, sizeof(AEAD_POLY350_EXPECTED_TAG));
    
    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly350_aead_inlined(AEAD_PLAINTEXT, AEAD_KEY, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("AEAD ChaCha20-Poly350_inlined ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly350_inlined tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY350_EXPECTED_TAG, sizeof(AEAD_POLY350_EXPECTED_TAG));

    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly350_aead_cache(AEAD_PLAINTEXT, AEAD_KEY, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("AEAD ChaCha20-Poly350_cache ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly350_cache tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY350_EXPECTED_TAG, sizeof(AEAD_POLY350_EXPECTED_TAG));

    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly350_aead_precompute(AEAD_PLAINTEXT, AEAD_KEY, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("AEAD ChaCha20-Poly350_precompute ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly350_precompute tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY350_EXPECTED_TAG, sizeof(AEAD_POLY350_EXPECTED_TAG));

    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly350_aead_aliasing(AEAD_PLAINTEXT, AEAD_KEY, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("AEAD ChaCha20-Poly350_aliasing ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly350_aliasing tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY350_EXPECTED_TAG, sizeof(AEAD_POLY350_EXPECTED_TAG));

    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly350_aead_unroll(AEAD_PLAINTEXT, AEAD_KEY, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("AEAD ChaCha20-Poly350_unroll ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly350_unroll tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY350_EXPECTED_TAG, sizeof(AEAD_POLY350_EXPECTED_TAG));

    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly350_aead_intrinsics(AEAD_PLAINTEXT, AEAD_KEY, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("AEAD ChaCha20-Poly350_intrinsics ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly350_intrinsics tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY350_EXPECTED_TAG, sizeof(AEAD_POLY350_EXPECTED_TAG));

    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly350_aead_ilp(AEAD_PLAINTEXT, AEAD_KEY, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("AEAD ChaCha20-Poly350_ilp ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly350_ilp tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY350_EXPECTED_TAG, sizeof(AEAD_POLY350_EXPECTED_TAG));
    
    memset(out, 1, OUTPUT_SIZE);
    chacha20_poly350_aead_AVX512(AEAD_PLAINTEXT, AEAD_KEY, AEAD_NONCE, AEAD_AAD, sizeof(AEAD_AAD), sizeof(AEAD_PLAINTEXT), out);
    failures += check_bytes("AEAD ChaCha20-Poly350_AVX512 ciphertext", out, AEAD_EXPECTED_CIPHERTEXT, sizeof(AEAD_EXPECTED_CIPHERTEXT));
    failures += check_bytes("AEAD ChaCha20-Poly350_AVX512 tag", out + sizeof(AEAD_PLAINTEXT), AEAD_POLY350_EXPECTED_TAG, sizeof(AEAD_POLY350_EXPECTED_TAG));
    
    return failures ? 1 : 0;
}
