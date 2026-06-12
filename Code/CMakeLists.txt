cmake_minimum_required(VERSION 3.21)
project(ASL LANGUAGES C)

set(CMAKE_C_STANDARD 23)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_C_EXTENSIONS ON)
set(CMAKE_INTERPROCEDURAL_OPTIMIZATION OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# Require GCC 15.2.0+
if(NOT CMAKE_C_COMPILER_ID STREQUAL "GNU")
    message(FATAL_ERROR
        "This project requires GCC. Detected compiler: ${CMAKE_C_COMPILER_ID}")
endif()

if(CMAKE_C_COMPILER_VERSION VERSION_LESS "15.2.0")
    message(FATAL_ERROR
        "This project requires GCC >= 15.2.0. "
        "Detected version: ${CMAKE_C_COMPILER_VERSION}")
endif()

# Lock build type for Ninja/Make
if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)
endif()

# Find OpenSSL for EVP APIs
find_package(OpenSSL REQUIRED)

file(GLOB CHACHA_SOURCES
    CONFIGURE_DEPENDS
    "${CMAKE_SOURCE_DIR}/src/chacha/*.c"
)

file(GLOB POLY1305_SOURCES
    CONFIGURE_DEPENDS
    "${CMAKE_SOURCE_DIR}/src/poly1305/*.c"
)

file(GLOB POLY350_SOURCES
    CONFIGURE_DEPENDS
    "${CMAKE_SOURCE_DIR}/src/poly350/*.c"
)

file(GLOB IOPS_COUNT_SOURCES
    CONFIGURE_DEPENDS
    "${CMAKE_SOURCE_DIR}/bench/iops_count/**/*.c"
)

# Common implementation files.
# Do NOT put files containing main() here.
set(COMMON_SOURCES
    ${CHACHA_SOURCES}
    ${POLY1305_SOURCES}
    ${POLY350_SOURCES}
    src/final_reduction_flag.c
    src/profiler.c
)

# Optimizations
# Group them into libraries with their specific flags
add_library(CHACHA_POLY1305_SCALAR OBJECT
    "${CMAKE_SOURCE_DIR}/src/chacha_poly1305/0_Baseline.c"
    "${CMAKE_SOURCE_DIR}/src/chacha_poly1305/1_Inlined.c"
    "${CMAKE_SOURCE_DIR}/src/chacha_poly1305/2_Basic_opt.c"
    "${CMAKE_SOURCE_DIR}/src/chacha_poly1305/3_Aliasing.c"
    "${CMAKE_SOURCE_DIR}/src/chacha_poly1305/4_Advanced_opt.c"
    "${CMAKE_SOURCE_DIR}/src/chacha_poly1305/5_Ctx_opt.c"
    "${CMAKE_SOURCE_DIR}/src/chacha_poly1305/6_Mixed.c"
    "${CMAKE_SOURCE_DIR}/src/chacha_poly1305/7_Chunked.c"
)
target_compile_options(CHACHA_POLY1305_SCALAR PRIVATE
    -fno-tree-vectorize
)

add_library(CHACHA_POLY1305_AVX2 OBJECT
    "${CMAKE_SOURCE_DIR}/src/chacha_poly1305/Intrinsics.c"
    "${CMAKE_SOURCE_DIR}/src/chacha_poly1305/8_Intrinsics.c"
    "${CMAKE_SOURCE_DIR}/src/chacha_poly1305/9_FourBlock.c"
    "${CMAKE_SOURCE_DIR}/src/chacha_poly1305/Best.c"
)
target_compile_options(CHACHA_POLY1305_AVX2 PRIVATE
    -mavx2
)

add_library(CHACHA_POLY1305_AVX512 OBJECT
    "${CMAKE_SOURCE_DIR}/src/chacha_poly1305/10_AVX512.c"
    "${CMAKE_SOURCE_DIR}/src/chacha_poly1305/OpenSSL.c"
)
target_compile_options(CHACHA_POLY1305_AVX512 PRIVATE
    -mavx512f
    -mavx512vl
    -mavx512bw
    -mavx512dq
)

add_library(CHACHA_POLY350_SCALAR OBJECT
    "${CMAKE_SOURCE_DIR}/src/chacha_poly350/0_Baseline.c"
    "${CMAKE_SOURCE_DIR}/src/chacha_poly350/1_Inlined.c"
    "${CMAKE_SOURCE_DIR}/src/chacha_poly350/2_Cache.c"
    "${CMAKE_SOURCE_DIR}/src/chacha_poly350/3_Precompute.c"
    "${CMAKE_SOURCE_DIR}/src/chacha_poly350/4_Aliasing.c"
    "${CMAKE_SOURCE_DIR}/src/chacha_poly350/5_Unroll.c"
)
target_compile_options(CHACHA_POLY350_SCALAR PRIVATE
    -fno-tree-vectorize
)

add_library(CHACHA_POLY350_AVX2 OBJECT
    "${CMAKE_SOURCE_DIR}/src/chacha_poly350/6_Intrinsics.c"
    "${CMAKE_SOURCE_DIR}/src/chacha_poly350/7_ILP.c"
)
target_compile_options(CHACHA_POLY350_AVX2 PRIVATE
    -mavx2
)

add_library(CHACHA_POLY350_AVX512 OBJECT
    "${CMAKE_SOURCE_DIR}/src/chacha_poly350/8_AVX512.c"
)
target_compile_options(CHACHA_POLY350_AVX512 PRIVATE
    -mavx512f
    -mavx512vl
    -mavx512bw
    -mavx512dq
)

target_include_directories(CHACHA_POLY1305_SCALAR PRIVATE include)
target_include_directories(CHACHA_POLY1305_AVX2 PRIVATE include)
target_include_directories(CHACHA_POLY1305_AVX512 PRIVATE include)

target_include_directories(CHACHA_POLY350_SCALAR PRIVATE include)
target_include_directories(CHACHA_POLY350_AVX2 PRIVATE include)
target_include_directories(CHACHA_POLY350_AVX512 PRIVATE include)

set(OPTIMIZATIONS
    $<TARGET_OBJECTS:CHACHA_POLY1305_SCALAR>
    $<TARGET_OBJECTS:CHACHA_POLY1305_AVX2>
    $<TARGET_OBJECTS:CHACHA_POLY1305_AVX512>
    $<TARGET_OBJECTS:CHACHA_POLY350_SCALAR>
    $<TARGET_OBJECTS:CHACHA_POLY350_AVX2>
    $<TARGET_OBJECTS:CHACHA_POLY350_AVX512>
)

# Helper function to apply the same config to all executables
function(configure_asl_target target_name)
    target_include_directories(${target_name} PRIVATE include)

    target_compile_definitions(${target_name} PRIVATE
        NDEBUG
    )

    target_compile_options(${target_name} PRIVATE
        # Undefine before system headers can set it, then pin to 0
        -U_FORTIFY_SOURCE
        -D_FORTIFY_SOURCE=0

        # Fixed CPU target
        -march=x86-64-v3
        -mtune=generic

        # Optimization
        -O3
        -fomit-frame-pointer
        -fno-math-errno
        -fno-ipa-icf

        # No hardening overhead
        -fno-stack-protector

        # Deterministic builds
        -ffile-prefix-map=${CMAKE_SOURCE_DIR}=.
        -fmacro-prefix-map=${CMAKE_SOURCE_DIR}=.
        -frandom-seed=ASL_BENCHMARK

        # Warnings
        -Wall
        -Wextra
        -Werror
    )

    # Link OpenSSL crypto library for EVP_* symbols
    target_link_libraries(${target_name} PRIVATE OpenSSL::Crypto)
    if(UNIX AND NOT APPLE)
        target_compile_options(${target_name} PRIVATE -fno-plt)
        target_link_options(${target_name} PRIVATE -Wl,-z,now)
    endif()
endfunction()

# Main executable
add_executable(main
    src/main.c
    ${COMMON_SOURCES}
    ${OPTIMIZATIONS}
)
configure_asl_target(main)

# Correctness tests
add_executable(test_correctness
    tests/test_correctness.c
    ${COMMON_SOURCES}
    ${OPTIMIZATIONS}
)
configure_asl_target(test_correctness)

# Benchmark executable
add_executable(bench
    bench/bench.c
    ${COMMON_SOURCES}
    ${OPTIMIZATIONS}
    ${IOPS_COUNT_SOURCES}
)
configure_asl_target(bench)

target_include_directories(bench PRIVATE
    bench
)

# Simple instrumentation profiler executable
add_executable(profile
    bench/profile.c
    ${COMMON_SOURCES}
    ${OPTIMIZATIONS}
)
configure_asl_target(profile)

target_include_directories(profile PRIVATE
    bench
)

# Perf executable. Uses Linux perf_event_open, unavailable on MinGW/Windows.
if(UNIX AND NOT APPLE)
    add_executable(perf
        bench/perf.c
        ${COMMON_SOURCES}
    ${OPTIMIZATIONS}
        ${IOPS_COUNT_SOURCES}
    )
    configure_asl_target(perf)
else()
    message(STATUS "Skipping perf target: Linux perf_event_open is unavailable on this platform")
endif()
