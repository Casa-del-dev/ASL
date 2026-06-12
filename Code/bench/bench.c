#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

#include "bench.h"
#include "iops_count/chacha_poly350/chacha_poly350.h"
#include "iops_count/chacha_poly1305/chacha_poly1305.h"

extern int final_reduction_taken;

static int run_single_call(const char *mode, size_t plaintext_size) {
    aead_func_t f = NULL;
    char print_name[128];

    if (get_function((char *)mode, &f, print_name) != 0) {
        return 1;
    }

    f(
        plaintext,
        BENCH_KEY,
        BENCH_NONCE,
        BENCH_AAD,
        sizeof(BENCH_AAD),
        plaintext_size,
        out
    );

    printf("Size: %zu bytes\n", plaintext_size);
    printf("%s single call done\n", print_name);

    return 0;
}

static int run_mode(const char *mode, size_t plaintext_size) {
    printf("\nSize: %zu bytes\n", plaintext_size);

    if (strcmp(mode, "aead1305baseline") == 0) {
        final_reduction_taken = 0;

        chacha20_poly1305_aead_baseline(
            plaintext, BENCH_KEY, BENCH_NONCE,
            BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
        );

        uint64_t iops = chacha_poly1305_aead_baseline_iops(
            plaintext_size, sizeof(BENCH_AAD), final_reduction_taken
        );

        printf("AEAD 1305 baseline: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly1305_aead_baseline(
                plaintext, BENCH_KEY, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 1305 baseline IOPs: %llu\n", (unsigned long long)iops);
    }

    else if (strcmp(mode, "aead1305inlined") == 0) {
        final_reduction_taken = 0;

        chacha20_poly1305_aead_inlined(
            plaintext, BENCH_KEY, BENCH_NONCE,
            BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
        );

        uint64_t iops = chacha_poly1305_aead_inlined_iops(
            plaintext_size, sizeof(BENCH_AAD), final_reduction_taken
        );

        printf("AEAD 1305 inlined: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly1305_aead_inlined(
                plaintext, BENCH_KEY, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 1305 inlined IOPs: %llu\n", (unsigned long long)iops);
    }

    else if (strcmp(mode, "aead350baseline") == 0) {
        final_reduction_taken = 0;

        chacha20_poly350_aead_baseline(
            plaintext, BENCH_KEY, BENCH_NONCE,
            BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
        );

        uint64_t iops = chacha_poly350_aead_baseline_iops(
            plaintext_size, sizeof(BENCH_AAD), final_reduction_taken
        );

        printf("AEAD 350 baseline: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly350_aead_baseline(
                plaintext, BENCH_KEY, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 350 baseline IOPs: %llu\n", (unsigned long long)iops);
    }

    else if (strcmp(mode, "aead350inlined") == 0) {
        final_reduction_taken = 0;

        chacha20_poly350_aead_inlined(
            plaintext, BENCH_KEY, BENCH_NONCE,
            BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
        );

        uint64_t iops = chacha_poly350_aead_inlined_iops(
            plaintext_size, sizeof(BENCH_AAD), final_reduction_taken
        );

        printf("AEAD 350 inlined: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly350_aead_inlined(
                plaintext, BENCH_KEY, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 350 inlined IOPs: %llu\n", (unsigned long long)iops);
    }

    else if (strcmp(mode, "aead350cache") == 0) {
        printf("AEAD 350 cache: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly350_aead_cache(
                plaintext, BENCH_KEY, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 350 cache IOPs: %llu\n", (unsigned long long)chacha_poly350_aead_cache_iops(plaintext_size));
    }

    else if (strcmp(mode, "aead350precompute") == 0) {
        printf("AEAD 350 precompute: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly350_aead_precompute(
                plaintext, BENCH_KEY, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 350 precompute IOPs: %llu\n", (unsigned long long)chacha_poly350_aead_scalaropt_iops(plaintext_size));
    }

    else if (strcmp(mode, "aead350aliasing") == 0) {
        printf("AEAD 350 aliasing: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly350_aead_aliasing(
                plaintext, BENCH_KEY, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 350 aliasing IOPs: %llu\n", (unsigned long long)chacha_poly350_aead_scalaropt_iops(plaintext_size));
    }

    else if (strcmp(mode, "aead350unroll") == 0) {
        printf("AEAD 350 unroll: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly350_aead_unroll(
                plaintext, BENCH_KEY, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 350 unroll IOPs: %llu\n", (unsigned long long)chacha_poly350_aead_scalaropt_iops(plaintext_size));
    }

    else if (strcmp(mode, "aead350intrinsics") == 0) {
        printf("AEAD 350 intrinsics: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly350_aead_intrinsics(
                plaintext, BENCH_KEY, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 350 intrinsics IOPs: %llu\n", (unsigned long long)chacha_poly350_aead_vector_iops(plaintext_size));
    }

    else if (strcmp(mode, "aead350ilp") == 0) {
        printf("AEAD 350 ilp: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly350_aead_ilp(
                plaintext, BENCH_KEY, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 350 ilp IOPs: %llu\n", (unsigned long long)chacha_poly350_aead_vector_iops(plaintext_size));
    }

    else if (strcmp(mode, "aead350avx512") == 0) {
        printf("AEAD 350 AVX512: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly350_aead_AVX512(
                plaintext, BENCH_KEY, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 350 AVX512 IOPs: %llu\n", (unsigned long long)chacha_poly350_aead_vector_iops(plaintext_size));
    }

    else if (strcmp(mode, "aead1305basicopt") == 0) {
        printf("AEAD 1305 basic opt: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly1305_aead_basic_opt(
                plaintext, BENCH_KEY, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 1305 basic opt IOPs: %llu\n", (unsigned long long)chacha_poly1305_aead_aliasing_iops(plaintext_size));
    }

    else if (strcmp(mode, "aead1305aliasing") == 0) {
        printf("AEAD 1305 aliasing: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly1305_aead_aliasing(
                plaintext, BENCH_KEY, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 1305 aliasing IOPs: %llu\n", (unsigned long long)chacha_poly1305_aead_aliasing_iops(plaintext_size));
    }

    else if (strcmp(mode, "aead1305advancedopt") == 0) {
        printf("AEAD 1305 advanced opt: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly1305_aead_adv_opt(
                plaintext, BENCH_KEY, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 1305 advanced opt IOPs: %llu\n", (unsigned long long)chacha_poly1305_aead_advopt_iops(plaintext_size));
    }

    else if (strcmp(mode, "aead1305best") == 0) {
        printf("AEAD 1305 best: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly1305_aead_best(
                plaintext, BENCH_KEY, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 1305 best IOPs: %llu\n", (unsigned long long)chacha_poly1305_aead_vector_iops(plaintext_size));
    }

    else if (strcmp(mode, "aead1305ctxopt") == 0) {
        chacha20_key_ctx bench_ctx;
        chacha20_key_ctx_init(&bench_ctx, BENCH_KEY);

        printf("AEAD 1305 ctx: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly1305_aead_ctx_opt(
                plaintext, &bench_ctx, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 1305 ctx IOPs: %llu\n", (unsigned long long)chacha_poly1305_aead_aliasing_iops(plaintext_size));
    }

    else if (strcmp(mode, "aead1305mixed") == 0) {
        chacha20_key_ctx bench_ctx;
        chacha20_key_ctx_init(&bench_ctx, BENCH_KEY);

        printf("AEAD 1305 mixed: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly1305_aead_mixed(
                plaintext, &bench_ctx, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 1305 mixed IOPs: %llu\n", (unsigned long long)chacha_poly1305_aead_aliasing_iops(plaintext_size));
    }

    else if (strcmp(mode, "aead1305chunked") == 0) {
        chacha20_key_ctx bench_ctx;
        chacha20_key_ctx_init(&bench_ctx, BENCH_KEY);

        printf("AEAD 1305 chunked: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly1305_aead_chunked(
                plaintext, &bench_ctx, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 1305 chunked IOPs: %llu\n", (unsigned long long)chacha_poly1305_aead_aliasing_iops(plaintext_size));
    }

    else if (strcmp(mode, "aead1305optintrinsics") == 0) {
        printf("AEAD 1305 opt intrinsics: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly1305_aead_opt_intrinsics(
                plaintext, BENCH_KEY, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 1305 opt intrinsics IOPs: %llu\n", (unsigned long long)chacha_poly1305_aead_vector_iops(plaintext_size));
    }

    else if (strcmp(mode, "aead1305intrinsics") == 0) {
        printf("AEAD 1305 intrinsics: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly1305_aead_intrinsics(
                plaintext, BENCH_KEY, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 1305 intrinsics IOPs: %llu\n", (unsigned long long)chacha_poly1305_aead_vector_iops(plaintext_size));
    }

    else if (strcmp(mode, "aead13054blocks") == 0) {
        printf("AEAD 1305 4blocks: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly1305_aead_4blocks(
                plaintext, BENCH_KEY, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 1305 4blocks IOPs: %llu\n", (unsigned long long)chacha_poly1305_aead_vector_iops(plaintext_size));
    }

    else if (strcmp(mode, "aead1305avx512") == 0) {
        printf("AEAD 1305 AVX512: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly1305_aead_AVX512(
                plaintext, BENCH_KEY, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 1305 AVX512 IOPs: %llu\n", (unsigned long long)chacha_poly1305_aead_vector_iops(plaintext_size));
    }

    else if (strcmp(mode, "aead1305best") == 0) {
        printf("AEAD 1305 best: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly1305_aead_best(
                plaintext, BENCH_KEY, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 1305 best IOPs: %llu\n", (unsigned long long)chacha_poly1305_aead_vector_iops(plaintext_size));
    }

    else if (strcmp(mode, "aead1305openssl") == 0) {
        printf("AEAD 1305 OpenSSL: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_poly1305_aead_openssl(
                plaintext, BENCH_KEY, BENCH_NONCE,
                BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out
            ))
        );
        printf("AEAD 1305 OpenSSL IOPs: %llu\n", (unsigned long long)chacha_poly1305_aead_vector_iops(plaintext_size));
    }

    else if (strcmp(mode, "poly1305intrinsics") == 0) {
        printf("Poly1305 intrinsics: %llu cycles\n",
            BENCH_FUNC_TSC(poly1305_intrinsics(
                plaintext, BENCH_KEY, plaintext_size, out
            ))
        );
    }

    else if (strcmp(mode, "chachaintrinsics") == 0) {
        printf("Chacha20 aligned8: %llu cycles\n",
            BENCH_FUNC_TSC(chacha20_aligned8(
                plaintext, BENCH_KEY, BENCH_NONCE, plaintext_size, out
            ))
        );
    }

    else {
        fprintf(stderr, "Unknown benchmark mode: %s\n", mode);
        return 1;
    }

    return 0;
}

int main(int argc, char **argv) {
    const char *mode = (argc >= 2) ? argv[1] : "aead1305optintrinsics";

    /*
     * Optional single-size mode.
     *
     * Needed by bench/run_iops.sh so Intel SDE traces exactly one plaintext size
     * at a time:
     *
     *   ./build/bench aead1305optintrinsics 256
     */
    if (getenv("ASL_SINGLE_CALL") != NULL) {
        if (argc < 3) {
            fprintf(stderr, "ASL_SINGLE_CALL requires a plaintext size argument\n");
            return 1;
        }

        size_t plaintext_size = (size_t)strtoull(argv[2], NULL, 10);
        return run_single_call(mode, plaintext_size);
    }

    if (argc >= 3) {
        size_t plaintext_size = (size_t)strtoull(argv[2], NULL, 10);
        return run_mode(mode, plaintext_size);
    }

    for (size_t plaintext_size = MIN_PTXT_SIZE;
         plaintext_size <= MAX_PTXT_SIZE;
         plaintext_size *= PTXT_SIZE_INCR) {
        if (run_mode(mode, plaintext_size) != 0) {
            fprintf(stderr,
                "Valid modes include: "
                "aead1305baseline, aead1305inlined, aead1305best, "
                "aead1305openssl, aead1305optintrinsics, "
                "aead350baseline, aead350inlined, aead350cache, "
                "poly1305intrinsics\n"
            );
            return 1;
        }
    }

    return 0;
}
