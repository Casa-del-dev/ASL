#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "bench.h"
#include "profiler.h"

#define PROFILE_DEFAULT_SIZE 1024
#define PROFILE_DEFAULT_RUNS 100

typedef enum {
    PROFILE_KIND_WHOLE_FUNCTION,
    PROFILE_KIND_AEAD1305_BASELINE_PHASES,
    PROFILE_KIND_AEAD350_BASELINE_PHASES,
    PROFILE_KIND_AEAD1305_INLINED_PHASES,
    PROFILE_KIND_AEAD350_INLINED_PHASES,
} profile_kind_t;

typedef struct {
    aead_func_t function;
    const char *function_name;
    size_t plaintext_size;
    int runs;
    profile_kind_t kind;
    profiler_t *profiler;
} profile_aead_ctx_t;

static void profile_chacha_state_init(
    uint32_t state[16],
    const uint8_t key[32],
    const uint8_t nonce[12],
    uint32_t counter
) {
    state[0] = 0x61707865;
    state[1] = 0x3320646e;
    state[2] = 0x79622d32;
    state[3] = 0x6b206574;

    for (int i = 0; i < 8; i++) {
        const uint8_t *p = key + i * 4;
        state[4 + i] =
            (uint32_t)p[0] |
            ((uint32_t)p[1] << 8) |
            ((uint32_t)p[2] << 16) |
            ((uint32_t)p[3] << 24);
    }

    state[12] = counter;

    for (int i = 0; i < 3; i++) {
        const uint8_t *p = nonce + i * 4;
        state[13 + i] =
            (uint32_t)p[0] |
            ((uint32_t)p[1] << 8) |
            ((uint32_t)p[2] << 16) |
            ((uint32_t)p[3] << 24);
    }
}

#define PROFILE_CHACHA_QR(a, b, c, d) \
    do {                              \
        a += b; d ^= a; d = (d << 16) | (d >> 16); \
        c += d; b ^= c; b = (b << 12) | (b >> 20); \
        a += b; d ^= a; d = (d << 8) | (d >> 24);  \
        c += d; b ^= c; b = (b << 7) | (b >> 25);  \
    } while (0)

static void profile_chacha_rounds(uint32_t state[16]) {
    for (int i = 0; i < 10; i++) {
        PROFILE_CHACHA_QR(state[0], state[4], state[8], state[12]);
        PROFILE_CHACHA_QR(state[1], state[5], state[9], state[13]);
        PROFILE_CHACHA_QR(state[2], state[6], state[10], state[14]);
        PROFILE_CHACHA_QR(state[3], state[7], state[11], state[15]);

        PROFILE_CHACHA_QR(state[0], state[5], state[10], state[15]);
        PROFILE_CHACHA_QR(state[1], state[6], state[11], state[12]);
        PROFILE_CHACHA_QR(state[2], state[7], state[8], state[13]);
        PROFILE_CHACHA_QR(state[3], state[4], state[9], state[14]);
    }
}

static void profile_chacha_block_from_state(
    const uint32_t input_state[16],
    uint8_t output[64]
) {
    uint32_t working_state[16];

    memcpy(working_state, input_state, sizeof(working_state));
    profile_chacha_rounds(working_state);

    for (int i = 0; i < 16; i++) {
        working_state[i] += input_state[i];
    }

    for (int i = 0; i < 16; i++) {
        uint32_t x = working_state[i];
        output[4 * i + 0] = (uint8_t)(x & 0xff);
        output[4 * i + 1] = (uint8_t)((x >> 8) & 0xff);
        output[4 * i + 2] = (uint8_t)((x >> 16) & 0xff);
        output[4 * i + 3] = (uint8_t)((x >> 24) & 0xff);
    }
}

static void profile_chacha_encrypt_inlined(
    const uint8_t *plaintext,
    const uint8_t key[32],
    const uint8_t nonce[12],
    size_t plaintext_size,
    uint8_t *out
) {
    uint32_t cipher_state[16];
    uint8_t keystream[64];
    size_t offset = 0;

    profile_chacha_state_init(cipher_state, key, nonce, 1);

    while (offset < plaintext_size) {
        profile_chacha_block_from_state(cipher_state, keystream);

        size_t remaining = plaintext_size - offset;
        size_t block_size = remaining < 64 ? remaining : 64;

        for (size_t i = 0; i < block_size; i++) {
            out[offset + i] = plaintext[offset + i] ^ keystream[i];
        }

        cipher_state[12]++;
        offset += block_size;
    }
}

static void profile_aead1305_baseline_phases(profile_aead_ctx_t *ctx) {
    for (int run = 0; run < ctx->runs; run++) {
        uint8_t encrypted_nonce[64];
        ChaCha20Baseline ctx_key;
        size_t aad_padded_len = 0;
        size_t ptxt_padded_len = 0;
        size_t mac_data_len = 0;
        uint8_t *mac_data = NULL;
        uint64_t other_ns = 0;
        uint64_t other_start_ns = 0;

        PROFILER_SECTION(ctx->profiler, "1 key setup", {
            chacha20_baseline_init(&ctx_key, BENCH_KEY, BENCH_NONCE, 0);
        });

        PROFILER_SECTION(ctx->profiler, "2 one-time MAC key", {
            chacha20_block(&ctx_key, encrypted_nonce);
        });

        PROFILER_SECTION(ctx->profiler, "3 encrypt plaintext", {
            chacha20_baseline(
                plaintext,
                BENCH_KEY,
                BENCH_NONCE,
                ctx->plaintext_size,
                out
            );
        });

        other_start_ns = profiler_now_ns();
        aad_padded_len = (sizeof(BENCH_AAD) + 15) & ~((size_t)15);
        ptxt_padded_len = (ctx->plaintext_size + 15) & ~((size_t)15);
        mac_data_len = aad_padded_len + ptxt_padded_len + 16;
        mac_data = calloc(1, mac_data_len);

        if (mac_data == NULL) {
            fprintf(stderr, "Failed to allocate MAC input\n");
            return;
        }

        memcpy(mac_data, BENCH_AAD, sizeof(BENCH_AAD));
        memcpy(mac_data + aad_padded_len, out, ctx->plaintext_size);
        memcpy(
            &mac_data[aad_padded_len + ptxt_padded_len],
            &(size_t){sizeof(BENCH_AAD)},
            8
        );
        memcpy(
            &mac_data[aad_padded_len + ptxt_padded_len + 8],
            &ctx->plaintext_size,
            8
        );
        other_ns += profiler_now_ns() - other_start_ns;

        PROFILER_SECTION(ctx->profiler, "4 compute Poly1305 tag", {
            poly1305_baseline(
                mac_data,
                encrypted_nonce,
                mac_data_len,
                out + ctx->plaintext_size
            );
        });

        other_start_ns = profiler_now_ns();
        free(mac_data);
        other_ns += profiler_now_ns() - other_start_ns;
        profiler_add_sample_ns(ctx->profiler, "5 other overhead", other_ns);
    }
}

static void profile_aead350_baseline_phases(profile_aead_ctx_t *ctx) {
    for (int run = 0; run < ctx->runs; run++) {
        uint8_t encrypted_nonce[64];
        ChaCha20Baseline ctx_key;
        size_t aad_padded_len = 0;
        size_t ptxt_padded_len = 0;
        size_t mac_data_len = 0;
        uint8_t *mac_data = NULL;
        uint64_t other_ns = 0;
        uint64_t other_start_ns = 0;

        PROFILER_SECTION(ctx->profiler, "1 key setup", {
            chacha20_baseline_init(&ctx_key, BENCH_KEY, BENCH_NONCE, 0);
        });

        PROFILER_SECTION(ctx->profiler, "2 one-time MAC key", {
            chacha20_block(&ctx_key, encrypted_nonce);
        });

        PROFILER_SECTION(ctx->profiler, "3 encrypt plaintext", {
            chacha20_baseline(
                plaintext,
                BENCH_KEY,
                BENCH_NONCE,
                ctx->plaintext_size,
                out
            );
        });

        other_start_ns = profiler_now_ns();
        aad_padded_len = (sizeof(BENCH_AAD) + 15) & ~((size_t)15);
        ptxt_padded_len = (ctx->plaintext_size + 15) & ~((size_t)15);
        mac_data_len = aad_padded_len + ptxt_padded_len + 16;
        mac_data = calloc(1, mac_data_len);

        if (mac_data == NULL) {
            fprintf(stderr, "Failed to allocate MAC input\n");
            return;
        }

        memcpy(mac_data, BENCH_AAD, sizeof(BENCH_AAD));
        memcpy(mac_data + aad_padded_len, out, ctx->plaintext_size);
        memcpy(
            &mac_data[aad_padded_len + ptxt_padded_len],
            &(size_t){sizeof(BENCH_AAD)},
            8
        );
        memcpy(
            &mac_data[aad_padded_len + ptxt_padded_len + 8],
            &ctx->plaintext_size,
            8
        );
        other_ns += profiler_now_ns() - other_start_ns;

        PROFILER_SECTION(ctx->profiler, "4 compute Poly350 tag", {
            poly350_baseline(
                mac_data,
                encrypted_nonce,
                mac_data_len,
                out + ctx->plaintext_size
            );
        });

        other_start_ns = profiler_now_ns();
        free(mac_data);
        other_ns += profiler_now_ns() - other_start_ns;
        profiler_add_sample_ns(ctx->profiler, "5 other overhead", other_ns);
    }
}

static void profile_aead1305_inlined_phases(profile_aead_ctx_t *ctx) {
    for (int run = 0; run < ctx->runs; run++) {
        uint8_t encrypted_nonce[64];
        uint32_t key_state[16];
        size_t aad_padded_len = 0;
        size_t ptxt_padded_len = 0;
        size_t mac_data_len = 0;
        uint8_t *mac_data = NULL;
        uint64_t other_ns = 0;
        uint64_t other_start_ns = 0;

        PROFILER_SECTION(ctx->profiler, "1 key setup", {
            profile_chacha_state_init(key_state, BENCH_KEY, BENCH_NONCE, 0);
        });

        PROFILER_SECTION(ctx->profiler, "2 one-time MAC key", {
            profile_chacha_block_from_state(key_state, encrypted_nonce);
        });

        PROFILER_SECTION(ctx->profiler, "3 encrypt plaintext", {
            profile_chacha_encrypt_inlined(
                plaintext,
                BENCH_KEY,
                BENCH_NONCE,
                ctx->plaintext_size,
                out
            );
        });

        other_start_ns = profiler_now_ns();
        aad_padded_len = (sizeof(BENCH_AAD) + 15) & ~((size_t)15);
        ptxt_padded_len = (ctx->plaintext_size + 15) & ~((size_t)15);
        mac_data_len = aad_padded_len + ptxt_padded_len + 16;
        mac_data = calloc(1, mac_data_len);

        if (mac_data == NULL) {
            fprintf(stderr, "Failed to allocate MAC input\n");
            return;
        }

        memcpy(mac_data, BENCH_AAD, sizeof(BENCH_AAD));
        memcpy(mac_data + aad_padded_len, out, ctx->plaintext_size);
        memcpy(
            &mac_data[aad_padded_len + ptxt_padded_len],
            &(size_t){sizeof(BENCH_AAD)},
            8
        );
        memcpy(
            &mac_data[aad_padded_len + ptxt_padded_len + 8],
            &ctx->plaintext_size,
            8
        );
        other_ns += profiler_now_ns() - other_start_ns;

        PROFILER_SECTION(ctx->profiler, "4 compute Poly1305 tag", {
            poly1305_baseline(
                mac_data,
                encrypted_nonce,
                mac_data_len,
                out + ctx->plaintext_size
            );
        });

        other_start_ns = profiler_now_ns();
        free(mac_data);
        other_ns += profiler_now_ns() - other_start_ns;
        profiler_add_sample_ns(ctx->profiler, "5 other overhead", other_ns);
    }
}

static void profile_aead350_inlined_phases(profile_aead_ctx_t *ctx) {
    for (int run = 0; run < ctx->runs; run++) {
        uint8_t encrypted_nonce[64];
        uint32_t key_state[16];
        size_t aad_padded_len = 0;
        size_t ptxt_padded_len = 0;
        size_t mac_data_len = 0;
        uint8_t *mac_data = NULL;
        uint64_t other_ns = 0;
        uint64_t other_start_ns = 0;

        PROFILER_SECTION(ctx->profiler, "1 key setup", {
            profile_chacha_state_init(key_state, BENCH_KEY, BENCH_NONCE, 0);
        });

        PROFILER_SECTION(ctx->profiler, "2 one-time MAC key", {
            profile_chacha_block_from_state(key_state, encrypted_nonce);
        });

        PROFILER_SECTION(ctx->profiler, "3 encrypt plaintext", {
            profile_chacha_encrypt_inlined(
                plaintext,
                BENCH_KEY,
                BENCH_NONCE,
                ctx->plaintext_size,
                out
            );
        });

        other_start_ns = profiler_now_ns();
        aad_padded_len = (sizeof(BENCH_AAD) + 15) & ~((size_t)15);
        ptxt_padded_len = (ctx->plaintext_size + 15) & ~((size_t)15);
        mac_data_len = aad_padded_len + ptxt_padded_len + 16;
        mac_data = calloc(1, mac_data_len);

        if (mac_data == NULL) {
            fprintf(stderr, "Failed to allocate MAC input\n");
            return;
        }

        memcpy(mac_data, BENCH_AAD, sizeof(BENCH_AAD));
        memcpy(mac_data + aad_padded_len, out, ctx->plaintext_size);
        memcpy(
            &mac_data[aad_padded_len + ptxt_padded_len],
            &(size_t){sizeof(BENCH_AAD)},
            8
        );
        memcpy(
            &mac_data[aad_padded_len + ptxt_padded_len + 8],
            &ctx->plaintext_size,
            8
        );
        other_ns += profiler_now_ns() - other_start_ns;

        PROFILER_SECTION(ctx->profiler, "4 compute Poly350 tag", {
            poly350_baseline(
                mac_data,
                encrypted_nonce,
                mac_data_len,
                out + ctx->plaintext_size
            );
        });

        other_start_ns = profiler_now_ns();
        free(mac_data);
        other_ns += profiler_now_ns() - other_start_ns;
        profiler_add_sample_ns(ctx->profiler, "5 other overhead", other_ns);
    }
}

static void profile_whole_function(profile_aead_ctx_t *ctx) {
    for (int i = 0; i < ctx->runs; i++) {
        PROFILER_SECTION(ctx->profiler, "function call", {
            ctx->function(
                plaintext,
                BENCH_KEY,
                BENCH_NONCE,
                BENCH_AAD,
                sizeof(BENCH_AAD),
                ctx->plaintext_size,
                out
            );
        });
    }
}

static void run_profiled_aead(void *raw_ctx) {
    profile_aead_ctx_t *ctx = (profile_aead_ctx_t *)raw_ctx;

    switch (ctx->kind) {
        case PROFILE_KIND_AEAD1305_BASELINE_PHASES:
            profile_aead1305_baseline_phases(ctx);
            break;
        case PROFILE_KIND_AEAD350_BASELINE_PHASES:
            profile_aead350_baseline_phases(ctx);
            break;
        case PROFILE_KIND_AEAD1305_INLINED_PHASES:
            profile_aead1305_inlined_phases(ctx);
            break;
        case PROFILE_KIND_AEAD350_INLINED_PHASES:
            profile_aead350_inlined_phases(ctx);
            break;
        case PROFILE_KIND_WHOLE_FUNCTION:
        default:
            profile_whole_function(ctx);
            break;
    }
}

static uint64_t get_section_total_ns(
    const profiler_t *profiler,
    const char *section_name
) {
    for (size_t i = 0; i < profiler->section_count; i++) {
        if (strcmp(profiler->sections[i].name, section_name) == 0) {
            return profiler->sections[i].total_ns;
        }
    }

    return 0;
}

static uint64_t get_section_calls(
    const profiler_t *profiler,
    const char *section_name
) {
    for (size_t i = 0; i < profiler->section_count; i++) {
        if (strcmp(profiler->sections[i].name, section_name) == 0) {
            return profiler->sections[i].calls;
        }
    }

    return 0;
}

static profile_kind_t get_profile_kind(const char *mode) {
    if (strcmp(mode, "aead1305baseline") == 0) {
        return PROFILE_KIND_AEAD1305_BASELINE_PHASES;
    }

    if (strcmp(mode, "aead350baseline") == 0) {
        return PROFILE_KIND_AEAD350_BASELINE_PHASES;
    }

    if (strcmp(mode, "aead1305inlined") == 0) {
        return PROFILE_KIND_AEAD1305_INLINED_PHASES;
    }

    if (strcmp(mode, "aead350inlined") == 0) {
        return PROFILE_KIND_AEAD350_INLINED_PHASES;
    }

    if (strcmp(mode, "aead1305basicopt") == 0 ||
        strcmp(mode, "aead1305aliasing") == 0 ||
        strcmp(mode, "aead1305advancedopt") == 0 ||
        strcmp(mode, "aead1305best") == 0 ||
        strcmp(mode, "aead1305intrinsics") == 0 ||
        strcmp(mode, "aead1305optintrinsics") == 0 ||
        strcmp(mode, "aead13054blocks") == 0) {
        return PROFILE_KIND_AEAD1305_INLINED_PHASES;
    }

    if (strcmp(mode, "aead350cache") == 0 ||
        strcmp(mode, "aead350precompute") == 0 ||
        strcmp(mode, "aead350aliasing") == 0 ||
        strcmp(mode, "aead350unroll") == 0 ||
        strcmp(mode, "aead350intrinsics") == 0 ||
        strcmp(mode, "aead350ilp") == 0) {
        return PROFILE_KIND_AEAD350_INLINED_PHASES;
    }

    return PROFILE_KIND_WHOLE_FUNCTION;
}

int main(int argc, char **argv) {
    const char *mode = argc >= 2 ? argv[1] : "aead350baseline";
    size_t plaintext_size = argc >= 3
        ? (size_t)strtoull(argv[2], NULL, 10)
        : PROFILE_DEFAULT_SIZE;
    int runs = argc >= 4 ? atoi(argv[3]) : PROFILE_DEFAULT_RUNS;

    if (plaintext_size > MAX_PTXT_SIZE) {
        fprintf(stderr, "Plaintext size must be <= %d bytes\n", MAX_PTXT_SIZE);
        return 1;
    }

    if (runs <= 0) {
        fprintf(stderr, "Run count must be positive\n");
        return 1;
    }

    aead_func_t function = NULL;
    char print_name[128];

    if (get_function((char *)mode, &function, print_name) != 0) {
        return 1;
    }

    profiler_t profiler;
    profiler_init(&profiler, print_name);

    profile_aead_ctx_t ctx = {
        .function = function,
        .function_name = print_name,
        .plaintext_size = plaintext_size,
        .runs = runs,
        .kind = get_profile_kind(mode),
        .profiler = &profiler,
    };

    profiler_run(&profiler, run_profiled_aead, &ctx);
    profiler_print(&profiler);

    printf("\nFunction:       %s\n", ctx.function_name);
    printf("Profile style:  %s\n",
           ctx.kind == PROFILE_KIND_WHOLE_FUNCTION
               ? "whole function"
               : "internal phases");
    printf("Plaintext size: %zu bytes\n", ctx.plaintext_size);

    if (ctx.kind == PROFILE_KIND_WHOLE_FUNCTION) {
        uint64_t call_total_ns = get_section_total_ns(&profiler, "function call");
        uint64_t call_count = get_section_calls(&profiler, "function call");
        printf("Measured runs:  %d\n", ctx.runs);
        printf("Average call:   %.3f us\n",
               (double)call_total_ns / (double)call_count / 1000.0);
    } else {
        printf("Measured runs:  %d\n", ctx.runs);
    }

    return 0;
}
