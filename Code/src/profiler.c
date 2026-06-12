#include "profiler.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#ifdef _WIN32
#include <windows.h>
#else
#include <time.h>
#endif

uint64_t profiler_now_ns(void) {
#ifdef _WIN32
    static LARGE_INTEGER frequency;
    static int initialized = 0;
    LARGE_INTEGER counter;

    if (!initialized) {
        QueryPerformanceFrequency(&frequency);
        initialized = 1;
    }

    QueryPerformanceCounter(&counter);
    return (uint64_t)((counter.QuadPart * 1000000000ull) / frequency.QuadPart);
#else
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (uint64_t)ts.tv_sec * 1000000000ull + (uint64_t)ts.tv_nsec;
#endif
}

static profiler_section_t *profiler_find_section(
    profiler_t *profiler,
    const char *section_name
) {
    for (size_t i = 0; i < profiler->section_count; i++) {
        if (strcmp(profiler->sections[i].name, section_name) == 0) {
            return &profiler->sections[i];
        }
    }

    if (profiler->section_count == PROFILER_MAX_SECTIONS) {
        return NULL;
    }

    profiler_section_t *section = &profiler->sections[profiler->section_count++];
    section->name = section_name;
    section->calls = 0;
    section->total_ns = 0;
    section->min_ns = UINT64_MAX;
    section->max_ns = 0;
    section->active_start_ns = 0;
    section->active = 0;
    return section;
}

void profiler_init(profiler_t *profiler, const char *name) {
    profiler->name = name;
    profiler->total_ns = 0;
    profiler->section_count = 0;
}

void profiler_run(profiler_t *profiler, profiler_func_t function, void *ctx) {
    uint64_t start_ns = profiler_now_ns();
    function(ctx);
    profiler->total_ns += profiler_now_ns() - start_ns;
}

void profiler_begin(profiler_t *profiler, const char *section_name) {
    profiler_section_t *section = profiler_find_section(profiler, section_name);
    if (section == NULL || section->active) {
        return;
    }

    section->active_start_ns = profiler_now_ns();
    section->active = 1;
}

void profiler_end(profiler_t *profiler, const char *section_name) {
    profiler_section_t *section = profiler_find_section(profiler, section_name);
    if (section == NULL || !section->active) {
        return;
    }

    uint64_t elapsed_ns = profiler_now_ns() - section->active_start_ns;
    section->calls++;
    section->total_ns += elapsed_ns;

    if (elapsed_ns < section->min_ns) {
        section->min_ns = elapsed_ns;
    }

    if (elapsed_ns > section->max_ns) {
        section->max_ns = elapsed_ns;
    }

    section->active = 0;
}

void profiler_add_sample_ns(
    profiler_t *profiler,
    const char *section_name,
    uint64_t elapsed_ns
) {
    profiler_section_t *section = profiler_find_section(profiler, section_name);
    if (section == NULL) {
        return;
    }

    section->calls++;
    section->total_ns += elapsed_ns;

    if (elapsed_ns < section->min_ns) {
        section->min_ns = elapsed_ns;
    }

    if (elapsed_ns > section->max_ns) {
        section->max_ns = elapsed_ns;
    }
}

double profiler_ns_to_ms(uint64_t ns) {
    return (double)ns / 1000000.0;
}

void profiler_print(const profiler_t *profiler) {
    uint64_t section_total_ns = 0;

    for (size_t i = 0; i < profiler->section_count; i++) {
        section_total_ns += profiler->sections[i].total_ns;
    }

    uint64_t denominator_ns = profiler->total_ns != 0
        ? profiler->total_ns
        : section_total_ns;

    printf("\nProfile: %s\n", profiler->name);
    printf("Total:   %.3f ms\n", profiler_ns_to_ms(denominator_ns));
    double mean_total_us = 0.0;
    for (size_t i = 0; i < profiler->section_count; i++) {
        const profiler_section_t *section = &profiler->sections[i];
        if (section->calls != 0) {
            mean_total_us += (double)section->total_ns / (double)section->calls / 1000.0;
        }
    }

    printf("\n%-28s %12s %12s %12s %12s %8s\n",
           "section", "total ms", "min us", "mean us", "max us", "mean %");
    printf("--------------------------------------------------------------------------------\n");

    for (size_t i = 0; i < profiler->section_count; i++) {
        const profiler_section_t *section = &profiler->sections[i];
        double total_ms = profiler_ns_to_ms(section->total_ns);
        double min_us = section->calls == 0
            ? 0.0
            : (double)section->min_ns / 1000.0;
        double avg_us = section->calls == 0
            ? 0.0
            : (double)section->total_ns / (double)section->calls / 1000.0;
        double max_us = (double)section->max_ns / 1000.0;
        double pct = mean_total_us == 0.0
            ? 0.0
            : 100.0 * avg_us / mean_total_us;

        printf("%-28s %12.3f %12.3f %12.3f %12.3f %7.2f%%\n",
               section->name,
               total_ms,
               min_us,
               avg_us,
               max_us,
               pct);
    }
}
