#ifndef ASL_PROFILER_H
#define ASL_PROFILER_H

#include <stddef.h>
#include <stdint.h>

#define PROFILER_MAX_SECTIONS 64

typedef void (*profiler_func_t)(void *ctx);

typedef struct {
    const char *name;
    uint64_t calls;
    uint64_t total_ns;
    uint64_t min_ns;
    uint64_t max_ns;
    uint64_t active_start_ns;
    int active;
} profiler_section_t;

typedef struct {
    const char *name;
    uint64_t total_ns;
    profiler_section_t sections[PROFILER_MAX_SECTIONS];
    size_t section_count;
} profiler_t;

void profiler_init(profiler_t *profiler, const char *name);
void profiler_run(profiler_t *profiler, profiler_func_t function, void *ctx);
void profiler_begin(profiler_t *profiler, const char *section_name);
void profiler_end(profiler_t *profiler, const char *section_name);
uint64_t profiler_now_ns(void);
void profiler_add_sample_ns(
    profiler_t *profiler,
    const char *section_name,
    uint64_t elapsed_ns
);
void profiler_print(const profiler_t *profiler);
double profiler_ns_to_ms(uint64_t ns);

#define PROFILER_SECTION(profiler, section_name, code) \
    do {                                               \
        profiler_begin((profiler), (section_name));    \
        code;                                          \
        profiler_end((profiler), (section_name));      \
    } while (0)

#endif
