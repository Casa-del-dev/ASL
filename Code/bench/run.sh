#!/bin/bash

# Read all optimizations from the right file, and run make bench/perf with each one separately, redirecting the output to a text file

MODE=${1:?Usage: ./run.sh <bench | perf> <aead1305 | aead350 | all>}
INPUT=${2:?Usage: ./run.sh <bench | perf> <aead1305 | aead350 | all>}
if [[ "$INPUT" == "all" ]]
then
    OPTS=$(cat aead1305_opt_list.txt aead350_opt_list.txt)
else
    OPTS=$(cat ${INPUT}_opt_list.txt)
fi

cd ..
DATA_DIR="../Data/${MODE}/"
make rebuild
for OPT in $OPTS
do
    make $MODE ARGS=$OPT > "${DATA_DIR}${OPT}.txt"
done
