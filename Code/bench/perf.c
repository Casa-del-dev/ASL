#include "bench.h"

#include <linux/perf_event.h>
#include <sys/ioctl.h>
#include <sys/syscall.h>
#include <unistd.h>

#define PERF_RUNS 100
#define PERF_WARMUP 20

typedef struct {
    long long cycles;
    long long instructions;
} core_metrics_t;

typedef struct {
    long long l1_loads;
    long long l1_misses;
    long long llc_loads;
    long long llc_misses;
} cache_metrics_t;

int perf_event_open(struct perf_event_attr* hw_event,
                            pid_t pid,
                            int cpu,
                            int group_fd,
                            unsigned long flags) {
    return syscall(SYS_perf_event_open,
                   hw_event,
                   pid,
                   cpu,
                   group_fd,
                   flags);
}

int make_core_counter(uint64_t config) {
    struct perf_event_attr pe = {0};
    pe.type = PERF_TYPE_HARDWARE;
    pe.size = sizeof(struct perf_event_attr);

    pe.config = config;

    pe.disabled = 1;
    pe.exclude_kernel = 1;
    pe.exclude_hv = 1;

    int fd = perf_event_open(&pe, 0, -1, -1, 0);

    if (fd == -1) {
        perror("perf_event_open");
    }

    return fd;
}

void run_perf_core(aead_func_t f, const uint8_t *plaintext, const size_t plaintext_size) {
    // Warmup
    for (int r = 0; r < PERF_WARMUP; r++) f(plaintext, BENCH_KEY, BENCH_NONCE, BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out);
    
    
    int cycles_fd = make_core_counter(PERF_COUNT_HW_CPU_CYCLES);
    int instr_fd = make_core_counter(PERF_COUNT_HW_INSTRUCTIONS);

    // Reset, then enable, counters
    ioctl(cycles_fd, PERF_EVENT_IOC_RESET, 0);
    ioctl(instr_fd, PERF_EVENT_IOC_RESET, 0);
    ioctl(cycles_fd, PERF_EVENT_IOC_ENABLE, 0);
    ioctl(instr_fd, PERF_EVENT_IOC_ENABLE, 0);

    for (int r = 0; r < PERF_RUNS; r++) f(plaintext, BENCH_KEY, BENCH_NONCE, BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out);

    // Disable counters
    ioctl(cycles_fd, PERF_EVENT_IOC_DISABLE, 0);
    ioctl(instr_fd, PERF_EVENT_IOC_DISABLE, 0);

    // Read and print
    long long cycles;
    long long instructions;
    read(cycles_fd, &cycles, sizeof(long long));
    read(instr_fd, &instructions, sizeof(long long));
    cycles /= PERF_RUNS;
    instructions /= PERF_RUNS;
    double ipc = (double)instructions / cycles;
    printf("\t perf_cycles: %lld\n\t instructions: %lld\n\t perf_ipc: %lf\n",
            cycles, instructions, ipc);

    close(cycles_fd);
    close(instr_fd);
}

int make_cache_counter(uint64_t config) {
    struct perf_event_attr pe = {0};
    pe.type = PERF_TYPE_HW_CACHE;
    pe.size = sizeof(struct perf_event_attr);

    pe.config = config;

    pe.disabled = 1;
    pe.exclude_kernel = 1;
    pe.exclude_hv = 1;

    int fd = perf_event_open(&pe, 0, -1, -1, 0);

    if (fd == -1) {
        perror("perf_event_open");
    }

    return fd;
}

// Cache event encodings
#define L1D_LOADS   (PERF_COUNT_HW_CACHE_L1D | (PERF_COUNT_HW_CACHE_OP_READ << 8) | (PERF_COUNT_HW_CACHE_RESULT_ACCESS << 16))
#define L1D_MISSES  (PERF_COUNT_HW_CACHE_L1D | (PERF_COUNT_HW_CACHE_OP_READ << 8) | (PERF_COUNT_HW_CACHE_RESULT_MISS << 16))

#define LLC_LOADS   (PERF_COUNT_HW_CACHE_LL  | (PERF_COUNT_HW_CACHE_OP_READ << 8) | (PERF_COUNT_HW_CACHE_RESULT_ACCESS << 16))
#define LLC_MISSES  (PERF_COUNT_HW_CACHE_LL  | (PERF_COUNT_HW_CACHE_OP_READ << 8) | (PERF_COUNT_HW_CACHE_RESULT_MISS << 16))

void run_perf_cache(aead_func_t f, const uint8_t *plaintext, const size_t plaintext_size) {

    int l1_load = make_cache_counter(L1D_LOADS);
    int l1_miss = make_cache_counter(L1D_MISSES);
    int llc_load = make_cache_counter(LLC_LOADS);
    int llc_miss = make_cache_counter(LLC_MISSES);

    for (int r = 0; r < PERF_WARMUP; r++) f(plaintext, BENCH_KEY, BENCH_NONCE, BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out);

    ioctl(l1_load, PERF_EVENT_IOC_RESET, 0);
    ioctl(l1_miss, PERF_EVENT_IOC_RESET, 0);
    ioctl(llc_load, PERF_EVENT_IOC_RESET, 0);
    ioctl(llc_miss, PERF_EVENT_IOC_RESET, 0);

    ioctl(l1_load, PERF_EVENT_IOC_ENABLE, 0);
    ioctl(l1_miss, PERF_EVENT_IOC_ENABLE, 0);
    ioctl(llc_load, PERF_EVENT_IOC_ENABLE, 0);
    ioctl(llc_miss, PERF_EVENT_IOC_ENABLE, 0);

    for (int r = 0; r < PERF_RUNS; r++) f(plaintext, BENCH_KEY, BENCH_NONCE, BENCH_AAD, sizeof(BENCH_AAD), plaintext_size, out);

    ioctl(l1_load, PERF_EVENT_IOC_DISABLE, 0);
    ioctl(l1_miss, PERF_EVENT_IOC_DISABLE, 0);
    ioctl(llc_load, PERF_EVENT_IOC_DISABLE, 0);
    ioctl(llc_miss, PERF_EVENT_IOC_DISABLE, 0);

    long long l1_loads;
    long long l1_misses;
    long long llc_loads;
    long long llc_misses;
    read(l1_load, &l1_loads, sizeof(long long));
    read(l1_miss, &l1_misses, sizeof(long long));
    read(llc_load, &llc_loads, sizeof(long long));
    read(llc_miss, &llc_misses, sizeof(long long));
    l1_load/= PERF_RUNS;
    l1_misses /= PERF_RUNS;
    double l1_miss_pct = 100. * l1_misses / l1_loads;
    llc_loads /= PERF_RUNS;
    llc_misses /= PERF_RUNS;
    double llc_miss_pct = 100. * llc_misses / llc_loads;

    printf("\t L1 loads: %lld\n\t L1 miss pct: %lf\n\t LLC loads: %lld\n\t LLC miss pct: %lf\n",
            l1_loads, l1_miss_pct, llc_loads, llc_miss_pct);

    close(l1_load);
    close(l1_miss);
    close(llc_load);
    close(llc_miss);
}


int main(int argc, char *argv[]) {
    if (argc < 2) {
        printf("Usage: %s ARGS\n", argv[0]);
        return 1;
    }

    char name[40];
    char print_name[40];
    aead_func_t f;

    for (size_t plaintext_size = MIN_PTXT_SIZE; plaintext_size <= MAX_PTXT_SIZE; plaintext_size *= PTXT_SIZE_INCR) {
        printf("\nSize: %zu bytes\n", plaintext_size);

        for (int i = 1; i < argc; i++) {
            // Get the function pointer and the name to print
            strcpy(name, argv[i]);
            int fail = get_function(name, &f, print_name);
            if (fail) return 1;
            printf("%s:\n", print_name);

            // Core metrics (cycles, instructions)
            run_perf_core(f, plaintext, plaintext_size);

            // Cache metrics
            run_perf_cache(f, plaintext, plaintext_size);
        }
    }

    return 0;
}