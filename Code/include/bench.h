#ifndef BENCH_H
#define BENCH_H

#include <stdio.h>
#include <stdint.h>
#include <stddef.h>
#include <stdlib.h>

#include "chacha20.h"
#include "poly1305.h"
#include "poly350.h"
#include "chacha_poly1305.h"
#include "chacha_poly350.h"
#include "tsc_x86.h"


#define MIN_PTXT_SIZE (1 << 8)
#define MAX_PTXT_SIZE (1 << 26)
#define PTXT_SIZE_INCR 2

const uint8_t BENCH_KEY[32] = {
    0x00,0x01,0x02,0x03,0x04,0x05,0x06,0x07,
    0x08,0x09,0x0a,0x0b,0x0c,0x0d,0x0e,0x0f,
    0x10,0x11,0x12,0x13,0x14,0x15,0x16,0x17,
    0x18,0x19,0x1a,0x1b,0x1c,0x1d,0x1e,0x1f
};

const uint8_t BENCH_NONCE[12] = {
    0x00,0x00,0x00,0x09,
    0x00,0x00,0x00,0x4a,
    0x00,0x00,0x00,0x00
};

const uint8_t BENCH_AAD[12] = {
    0x50,0x51,0x52,0x53,
    0xc0,0xc1,0xc2,0xc3,
    0xc4,0xc5,0xc6,0xc7
};

uint8_t out[MAX_PTXT_SIZE + 16] __attribute__((aligned(32)));
const uint8_t plaintext[MAX_PTXT_SIZE] __attribute__((aligned(32)));

static inline int bench_cmp_myInt64(const void *a, const void *b) {
    const myInt64 *ia = (const myInt64 *)a;
    const myInt64 *ib = (const myInt64 *)b;

    if (*ia < *ib) return -1;
    if (*ia > *ib) return 1;
    return 0;
}

static inline myInt64 bench_median_myInt64(myInt64 *arr, int n) {
    qsort(arr, n, sizeof(myInt64), bench_cmp_myInt64);
    return arr[n / 2];
}

static inline void warmup_cache(void) {
    volatile uint8_t buffer[4096];

    for (size_t i = 0; i < sizeof(buffer); i++) {
        buffer[i] = (uint8_t)i;
    }
}

#define BENCH_FUNC_TSC(expr)                                                   \
    __extension__ ({                                                           \
        myInt64 cycles;                                                        \
        myInt64 start;                                                         \
        int i;                                                                 \
                                                                               \
        myInt64 cycles_required = 100000000;                                   \
        int num_runs = 8;                                                      \
                                                                               \
        while (num_runs < (1 << 14)) {                                         \
            start = start_tsc();                                               \
            for (i = 0; i < num_runs; ++i) {                                   \
                expr;                                                          \
            }                                                                  \
            cycles = stop_tsc(start);                                          \
                                                                               \
            if (cycles >= cycles_required) {                                   \
                break;                                                         \
            }                                                                  \
                                                                               \
            num_runs *= 2;                                                     \
        }                                                                      \
                                                                               \
        const int num_reps = 20;                                               \
        myInt64 results[num_reps];                                             \
                                                                               \
        for (int rep = 0; rep < num_reps; rep++) {                             \
            start = start_tsc();                                               \
            for (i = 0; i < num_runs; ++i) {                                   \
                expr;                                                          \
            }                                                                  \
            cycles = stop_tsc(start) / num_runs;                               \
            results[rep] = cycles;                                             \
        }                                                                      \
                                                                               \
        bench_median_myInt64(results, num_reps);                               \
    })

#endif

typedef void (*aead_func_t)(
    const uint8_t *plaintext,
    const uint8_t key[32],
    const uint8_t nonce[12],
    const uint8_t *aad,
    size_t aad_len,
    size_t ptxt_size,
    uint8_t *out
);

// from the string name (e.g. aead1305baseline, get the function pointer and the "official" name (e.g. AEAD 1305 baseline)
int get_function(char *name, aead_func_t *ptr_to_f, char *print_name) { 

    if (strcmp(name, "aead350baseline") == 0) {
        *ptr_to_f = chacha20_poly350_aead_baseline;
        strcpy(print_name, "AEAD 350 baseline");
    }

    else if (strcmp(name, "aead350inlined") == 0) {
        *ptr_to_f = chacha20_poly350_aead_inlined;
        strcpy(print_name, "AEAD 350 inlined");
    }

    else if (strcmp(name, "aead350cache") == 0) {
        *ptr_to_f = chacha20_poly350_aead_cache;
        strcpy(print_name, "AEAD 350 cache");
    }

    else if (strcmp(name, "aead350precompute") == 0) {
        *ptr_to_f = chacha20_poly350_aead_precompute;
        strcpy(print_name, "AEAD 350 precompute");
    }

    else if (strcmp(name, "aead350aliasing") == 0) {
        *ptr_to_f = chacha20_poly350_aead_aliasing;
        strcpy(print_name, "AEAD 350 aliasing");
    }

    else if (strcmp(name, "aead350unroll") == 0) {
        *ptr_to_f = chacha20_poly350_aead_unroll;
        strcpy(print_name, "AEAD 350 unroll");
    }

    else if (strcmp(name, "aead350intrinsics") == 0){
        *ptr_to_f = chacha20_poly350_aead_intrinsics;
        strcpy(print_name, "AEAD 350 intrinsics");
    }

    else if (strcmp(name, "aead350ilp") == 0){
        *ptr_to_f = chacha20_poly350_aead_ilp;
        strcpy(print_name, "AEAD 350 ilp");
    }

    else if (strcmp(name, "aead350avx512") == 0){
        *ptr_to_f = chacha20_poly350_aead_AVX512;
        strcpy(print_name, "AEAD 350 AVX512");
    }

    else if (strcmp(name, "aead1305baseline") == 0) {
        *ptr_to_f = chacha20_poly1305_aead_baseline;
        strcpy(print_name, "AEAD 1305 baseline");
    }

    else if (strcmp(name, "aead1305inlined") == 0) {
        *ptr_to_f = chacha20_poly1305_aead_inlined;
        strcpy(print_name, "AEAD 1305 inlined");
    }

    else if (strcmp(name, "aead1305basicopt") == 0){
        *ptr_to_f = chacha20_poly1305_aead_basic_opt;
        strcpy(print_name, "AEAD 1305 basic opt");
    }

    else if (strcmp(name, "aead1305aliasing") == 0){
        *ptr_to_f = chacha20_poly1305_aead_aliasing;
        strcpy(print_name, "AEAD 1305 aliasing");
    }

    else if (strcmp(name, "aead1305advancedopt") == 0){
        *ptr_to_f = chacha20_poly1305_aead_adv_opt;
        strcpy(print_name, "AEAD 1305 advanced opt");
    }

    else if (strcmp(name, "aead1305best") == 0){
        *ptr_to_f = chacha20_poly1305_aead_best;
        strcpy(print_name, "AEAD 1305 best");
    }

    else if (strcmp(name, "aead1305intrinsics") == 0){
        *ptr_to_f = chacha20_poly1305_aead_intrinsics;
        strcpy(print_name, "AEAD 1305 intrinsics");
    }
    
    else if (strcmp(name, "aead1305optintrinsics") == 0){
        *ptr_to_f = chacha20_poly1305_aead_opt_intrinsics;
        strcpy(print_name, "AEAD 1305 opt intrinsics");
    }

    else if (strcmp(name, "aead1305avx512") == 0){
        *ptr_to_f = chacha20_poly1305_aead_AVX512;
        strcpy(print_name, "AEAD 1305 AVX512");
    }

    else if (strcmp(name, "aead13054blocks") == 0){
        *ptr_to_f = chacha20_poly1305_aead_4blocks;
        strcpy(print_name, "AEAD 1305 4blocks");
    }

    else if (strcmp(name, "aead1305best") == 0){
        *ptr_to_f = chacha20_poly1305_aead_best;
        strcpy(print_name, "AEAD 1305 best");
    }

    else if (strcmp(name, "aead1305openssl") == 0) {
        *ptr_to_f = chacha20_poly1305_aead_openssl;
        strcpy(print_name, "OpenSSL AEAD 1305");
    }

    else {
        fprintf(stderr, "Unknown function name: %s\n", name);
        return 1;
    }
    return 0;

}
