#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdlib.h>
#ifdef _WIN32
#include <malloc.h>
#endif

#include "chacha_poly350.h"

typedef void (*aead_func_t)(
    const uint8_t *plaintext,
    const uint8_t key[32],
    const uint8_t nonce[12],
    const uint8_t *aad,
    size_t aad_len,
    size_t ptxt_size,
    uint8_t *out
);

static const char *test_function_name = "chacha20_poly350_aead_baseline";
static aead_func_t test_function = chacha20_poly350_aead_baseline;

static void *alloc_aligned32(size_t size) {
#ifdef _WIN32
    return _aligned_malloc(size, 32);
#else
    return aligned_alloc(32, size);
#endif
}

static void free_aligned32(void *ptr) {
#ifdef _WIN32
    _aligned_free(ptr);
#else
    free(ptr);
#endif
}

uint8_t* combine_args(int argc, char** argv) {
    size_t total_len = 0;
    for (int i = 1; i < argc; i++) {
        total_len += strlen(argv[i]);
    }

    size_t alloc_size = total_len + argc;
    alloc_size = (alloc_size + 31) & ~31;
    uint8_t* result = alloc_aligned32(alloc_size);
    if (!result) return NULL;

    uint8_t* current_ptr = result;
    for (int i = 1; i < argc; i++) {
        size_t len = strlen(argv[i]);
        memcpy(current_ptr, argv[i], len);
        current_ptr += len;

        if (i < argc - 1) {
            *current_ptr = ' ';
            current_ptr++;
        }
    }

    *current_ptr = '\0';
    return result;
}

static const uint8_t key[32] = {
    0x00,0x01,0x02,0x03,0x04,0x05,0x06,0x07,
    0x08,0x09,0x0a,0x0b,0x0c,0x0d,0x0e,0x0f,
    0x10,0x11,0x12,0x13,0x14,0x15,0x16,0x17,
    0x18,0x19,0x1a,0x1b,0x1c,0x1d,0x1e,0x1f
};

static const uint8_t nonce[12] = {
    0x00,0x00,0x00,0x09,
    0x00,0x00,0x00,0x4a,
    0x00,0x00,0x00,0x00
};

static const uint8_t aad[12] = {
    0x50,0x51,0x52,0x53,
    0xc0,0xc1,0xc2,0xc3,
    0xc4,0xc5,0xc6,0xc7
};

int main(int argc, char **argv) {
    if (argc < 2) {
        printf("Usage: %s <text>\n", argv[0]);
        return 1;
    }

    uint8_t *plaintext = combine_args(argc, argv);
    if (!plaintext) {
        printf("Failed to allocate plaintext\n");
        return 1;
    }

    const size_t plaintext_len = strlen((char*)plaintext);
    const size_t output_len = plaintext_len + 16;

    size_t alloc_output_len = (output_len + 31) & ~31;
    uint8_t *baseline_output = alloc_aligned32(alloc_output_len);
    uint8_t *my_output = alloc_aligned32(alloc_output_len);

    if (!baseline_output || !my_output) {
        printf("Failed to allocate output buffers\n");
        free_aligned32(plaintext);
        free_aligned32(baseline_output);
        free_aligned32(my_output);
        return 1;
    }

    chacha20_poly350_aead_baseline(
        plaintext,
        key,
        nonce,
        aad,
        sizeof(aad),
        plaintext_len,
        baseline_output
    );

    test_function(
        plaintext,
        key,
        nonce,
        aad,
        sizeof(aad),
        plaintext_len,
        my_output
    );

    printf("Plaintext: %s\n", plaintext);

    printf("\nBaseline function: chacha20_poly350_aead_baseline\n");
    printf("Baseline ciphertext (hex): ");
    for (size_t i = 0; i < plaintext_len; i++) {
        printf("%02x", baseline_output[i]);
    }

    printf("\nBaseline tag (hex): ");
    for (size_t i = 0; i < 16; i++) {
        printf("%02x", baseline_output[plaintext_len + i]);
    }

    printf("\n\nTesting function: %s\n", test_function_name);
    printf("My output ciphertext (hex): ");
    for (size_t i = 0; i < plaintext_len; i++) {
        printf("%02x", my_output[i]);
    }

    printf("\nMy output tag (hex): ");
    for (size_t i = 0; i < 16; i++) {
        printf("%02x", my_output[plaintext_len + i]);
    }

    int equal = memcmp(baseline_output, my_output, output_len) == 0;

    printf("\n\nEqual: %s\n", equal ? "true" : "false");

    free_aligned32(plaintext);
    free_aligned32(baseline_output);
    free_aligned32(my_output);

    return equal ? 0 : 1;
}
