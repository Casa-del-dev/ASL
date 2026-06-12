## `mapping.txt`

maps the if condition in `bench.c` to the relative path of the function it is supposed to run

## `bench.h`

Contains variables `MIN_PTXT_SIZE`, `MAX_PTXT_SIZE`, and `PTXT_SIZE_INCR `, as well as all the input variables for the functions to be benchmarked.

## `bench.c`

Uses rdtsc to measure runtime in cycles. To test a new function, add an if statement in `bench.c::run_mode()`. Also add it to the relevant .txt file.

## `perf.c`

Reads performance registers to report cycles, instructions, instructions per cycle, L1 cache loads and miss rate, and LLC loads and miss rate. Use as `make perf ARGS="arg1 arg2 ..."`. To test a new function, add an if statement in `bench.h::get_function()`. Also add it to the relevant .txt file.

## `run_iops.sh`

`./run.sh <aead1305 | aead350 | all>` generates the assembly code that are listed in the txt files, these assembly files are listed in `data/asm/`. And then counts the 128bit 256 bit and the 512 bits vector operations, which are listed in `data/iops/`.

## `run.sh`

`./run.sh <bench | perf> <aead1305 | aead350 | all>` calls either `make bench` or `make perf` with all the optimizations listed in the .txt files, one by one, and stores the output in the Data/ directory.
