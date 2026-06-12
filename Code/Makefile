BUILD_DIR ?= build
BUILD_TYPE ?= Release
C_COMPILER ?= gcc
CMAKE ?= cmake
PYTHON ?= python
ARGS ?= #aead1305aliasing
PROFILE_MODE ?= aead350baseline
PROFILE_SIZE ?= 1024
PROFILE_BIG_SIZE ?= 1048576
PROFILE_RUNS ?= 100
PROFILE_MODES ?= aead350baseline,aead350avx512,aead1305baseline,aead1305avx512
PROFILE_IMAGE ?= Plots/profiler/profile_$(PROFILE_MODE)_$(PROFILE_SIZE).svg
PROFILE_RAW ?= Data/profiler/profile_$(PROFILE_MODE)_$(PROFILE_SIZE).txt

NINJA_EXISTS := $(shell ninja --version >NUL 2>&1 && echo 1 || echo 0)

ifeq ($(OS),Windows_NT)
	EXE_EXT := .exe
	FALLBACK_GENERATOR := MinGW Makefiles
	MAIN_EXE  := .\$(BUILD_DIR)\main$(EXE_EXT)
	TEST_EXE  := .\$(BUILD_DIR)\test_correctness$(EXE_EXT)
	BENCH_EXE := .\$(BUILD_DIR)\bench$(EXE_EXT)
	PROFILE_EXE := .\$(BUILD_DIR)\profile$(EXE_EXT)
	PERF_EXE  := .\$(BUILD_DIR)\perf$(EXE_EXT)
else
	EXE_EXT :=
	FALLBACK_GENERATOR := Unix Makefiles
	MAIN_EXE  := ./$(BUILD_DIR)/main$(EXE_EXT)
	TEST_EXE  := ./$(BUILD_DIR)/test_correctness$(EXE_EXT)
	BENCH_EXE := ./$(BUILD_DIR)/bench$(EXE_EXT)
	PROFILE_EXE := ./$(BUILD_DIR)/profile$(EXE_EXT)
	PERF_EXE  := ./$(BUILD_DIR)/perf$(EXE_EXT)
endif

ifeq ($(NINJA_EXISTS),1)
	GENERATOR := Ninja
else
	GENERATOR := $(FALLBACK_GENERATOR)
endif

.PHONY: configure build rebuild run test bench profile profile-image profile-all profile-all-comparison plot clean help

help:
	@echo Available commands:
	@echo make configure : Configure CMake
	@echo make build     : Build the project
	@echo make rebuild   : Clean and build from scratch
	@echo make run       : Run the main executable
	@echo make test      : Run correctness tests
	@echo make bench     : Run benchmark executable
	@echo make profile   : Run instrumentation profiler
	@echo make profile-image : Create SVG image from profiler output
	@echo make profile-all : Create SVG images for selected profiler modes
	@echo make profile-all-comparison : Create SVG images for selected modes at small and big plaintext sizes
	@echo make perf		 : Run perf event profiler
	@echo make plot      : Run benchmark data generation and plot script
	@echo make clean     : Remove build directory
	@echo.
	@echo Examples:
	@echo make bench
	@echo make plot
	@echo mingw32-make profile-image PROFILE_MODE=aead350baseline PROFILE_SIZE=1024
	@echo mingw32-make profile-all-comparison PROFILE_RUNS=100
	@echo mingw32-make run ARGS=\"ciao come stai\"

configure:
ifeq ($(NINJA_EXISTS),1)
	@echo Using Ninja generator
else
	@echo Ninja not found, falling back to $(FALLBACK_GENERATOR)
endif
	@$(CMAKE) -S . -B $(BUILD_DIR) -G "$(GENERATOR)" -DCMAKE_BUILD_TYPE=$(BUILD_TYPE) -DCMAKE_C_COMPILER=$(C_COMPILER)

build: configure
	@$(CMAKE) --build $(BUILD_DIR) --parallel

rebuild: clean build

run: 
	@"$(MAIN_EXE)" $(ARGS)

test: 
	@"$(TEST_EXE)"

bench: 
	@"$(BENCH_EXE)" $(ARGS)

profile: configure
	@$(CMAKE) --build $(BUILD_DIR) --target profile --parallel
	@"$(PROFILE_EXE)" $(ARGS)

profile-image: configure
	@$(CMAKE) --build $(BUILD_DIR) --target profile --parallel
	@cd .. && $(PYTHON) plot_profiler.py --exe Code/$(BUILD_DIR)/profile$(EXE_EXT) --mode $(PROFILE_MODE) --size $(PROFILE_SIZE) --runs $(PROFILE_RUNS) --output $(PROFILE_IMAGE) --raw-output $(PROFILE_RAW)

profile-all: configure
	@$(CMAKE) --build $(BUILD_DIR) --target profile --parallel
	@cd .. && $(PYTHON) generate_analysis_outputs.py --profile-exe Code/$(BUILD_DIR)/profile$(EXE_EXT) --profiler-dir Plots/profiler --raw-profiler-dir Data/profiler --profile-size $(PROFILE_SIZE) --profile-runs $(PROFILE_RUNS) --modes $(PROFILE_MODES)

profile-all-comparison: configure
	@$(CMAKE) --build $(BUILD_DIR) --target profile --parallel
	@cd .. && $(PYTHON) generate_analysis_outputs.py --profile-exe Code/$(BUILD_DIR)/profile$(EXE_EXT) --profiler-dir Plots/profiler --raw-profiler-dir Data/profiler --profile-size $(PROFILE_SIZE) --profile-runs $(PROFILE_RUNS) --modes $(PROFILE_MODES)
	@cd .. && $(PYTHON) generate_analysis_outputs.py --profile-exe Code/$(BUILD_DIR)/profile$(EXE_EXT) --profiler-dir Plots/profiler --raw-profiler-dir Data/profiler --profile-size $(PROFILE_BIG_SIZE) --profile-runs $(PROFILE_RUNS) --modes $(PROFILE_MODES)

perf: 
ifeq ($(OS),Windows_NT)
	@echo perf target is only available on Linux because it uses perf_event_open.
else
	@"$(PERF_EXE)" $(ARGS)
endif

plot:
	@$(CMAKE) -E make_directory ../Data
	@$(CMAKE) -E make_directory ../Plots/runtime
	@"$(BENCH_EXE)" aead350baseline > ../Data/aead350baseline.txt
	@"$(BENCH_EXE)" aead350inlined  > ../Data/aead350inlined.txt
	@"$(BENCH_EXE)" aead1305baseline > ../Data/aead1305baseline.txt
	@"$(BENCH_EXE)" aead1305inlined  > ../Data/aead1305inlined.txt
	@cd .. && $(PYTHON) plot_iopspercycle.py

clean:
	@$(CMAKE) -E remove_directory $(BUILD_DIR)
