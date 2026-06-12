#!/usr/bin/env bash
set -euo pipefail

###############################################################################
# ASL dynamic IOPS counter, operation-first version
#
# Main change versus the old script:
#   1. First decide whether the mnemonic is a counted operation.
#   2. Only then infer scalar / xmm / ymm / zmm width from the actual instruction.
#   3. Add scalar IOPS + vector IOPS into one total counted_iops value.
#
# Usage:
#   ./bench/run_iops_fixed.sh <aead1305 | aead350 | all>
#
# Assumptions:
#   - You already built the project: make build
#   - The benchmark supports:
#       ASL_SINGLE_CALL=1 ./build/bench <opt> <plaintext_size>
#   - Intel SDE is available as sde64, or pass SDE=/path/to/sde64.
###############################################################################

###############################################################################
# EDIT HERE: operations that count as useful IOPS
#
# Keep these lists operation-based, not register-based. The parser checks these
# regexes before it looks at xmm/ymm/zmm operands.
#
# Default convention:
#   Count: arithmetic, logic, shifts/rotates, ternary logic, carry-less multiply,
#          and shuffles/permutes often used to implement vector rotates.
#   Do not count: loads, stores, moves, address arithmetic, branches, calls,
#                 comparisons, prefetches, vzeroupper, plain assignments.
#
# To modify the convention, edit the regexes below.
###############################################################################

# Vector/SIMD operations to count. These are matched against the mnemonic only.
COUNTED_VECTOR_RE='^(vpadd|vpsub|vpand|vpandn|vpor|vpxor|vpxord|vpxorq|vpsll|vpsrl|vpsra|vprol|vpror|vpshld|vpshrd|vpmul|vpmadd|vpclmul|vpternlog|vpshuf|vshuf|vperm|vpermi|vpermd|vpermq|vpunpck|vpack|vpalign|vpblend|vblend|vadd|vsub|vmul|vfmadd|vfmsub)'

# Scalar integer operations to count. These are also matched against mnemonic only.
COUNTED_SCALAR_RE='^(add|sub|adc|sbb|inc|dec|neg|imul|mul|mulx|xor|pxor|and|andn|or|not|shl|sal|shr|sar|rol|ror|rorx|rolx|shlx|shrx|sarx)'

# Operations explicitly excluded even if a regex above accidentally matches.
EXCLUDED_RE='^(v?mov|vmov|lea|prefetch|nop|ret|call|j[a-z]*|cmp|test|push|pop|endbr|vzeroupper|cltq|cdq|cqo)'

# By default, skip zero-idioms such as vxorps xmm0,xmm0,xmm0 and xorl eax,eax.
# They are usually assignments/clears, not algorithmic IOPS.
SKIP_ZERO_IDIOMS=1

# Assembly cannot perfectly distinguish algorithmic scalar adds from pointer updates.
# Keep this at 0 for a faithful dynamic instruction count. Set to 1 only if you
# want to exclude obvious address-update-like scalar instructions such as
#   addq $64, %rsi
# This is a heuristic and can undercount real 64-bit arithmetic.
SKIP_LIKELY_ADDRESS_UPDATES=${SKIP_LIKELY_ADDRESS_UPDATES:-0}

# Optional per-mnemonic weights. Most crypto/integer IOPS conventions use 1.
# Examples you may want to change:
#   export IOPS_WEIGHT_VPTERNLOG=3   # if you want ternary logic as 3 logic ops/lane
#   export IOPS_WEIGHT_VFMADD=2      # if you want FMA as multiply+add
IOPS_WEIGHT_DEFAULT=1
IOPS_WEIGHT_VPTERNLOG="${IOPS_WEIGHT_VPTERNLOG:-1}"
IOPS_WEIGHT_VFMADD="${IOPS_WEIGHT_VFMADD:-1}"
IOPS_WEIGHT_VFMSUB="${IOPS_WEIGHT_VFMSUB:-1}"

###############################################################################
# Benchmark/run configuration
###############################################################################

export PATH="$HOME/sde-external-9.48.0-2024-11-25-lin:$PATH"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CODE_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

INPUT=${1:?Usage: ./bench/run_iops_fixed.sh <aead1305 | aead350 | all>}

if [[ "$INPUT" != "aead1305" && "$INPUT" != "aead350" && "$INPUT" != "all" ]]; then
    echo "Error: INPUT must be aead1305, aead350, or all" >&2
    exit 1
fi

cd "$CODE_DIR"

OUT_DIR="../Data/iops"
ASM_DIR="../Data/asm"
mkdir -p "$OUT_DIR" "$ASM_DIR"

# Keep your flags as requested. Note: -mavx512* only allows the compiler to use
# AVX-512; it does not force every vector instruction to be 512-bit.
COMMON_FLAGS=(
    -U_FORTIFY_SOURCE
    -D_FORTIFY_SOURCE=0
    -march=x86-64-v3
    -mtune=generic
    -O3
    -mavx512f
    -mavx512vl
    -mavx512bw
    -mavx512dq
    -fomit-frame-pointer
    -fno-math-errno
    -fno-ipa-icf
    -fno-stack-protector
    -ffile-prefix-map="$CODE_DIR=."
    -fmacro-prefix-map="$CODE_DIR=."
    -frandom-seed=ASL_BENCHMARK
    -Wall
    -Wextra
    -Werror
    -Iinclude
    -S
    -fverbose-asm
)

# Match your benchmark size loop.
SIZES=(
    256
    512
    1024
    2048
    4096
    8192
    16384
    32768
    65536
    131072
    262144
    524288
    1048576
    2097152
    4194304
    8388608
    16777216
    33554432
    67108864
)

SDE_BIN="${SDE:-sde64}"
# SDE must emulate a CPU that supports the instructions in the benchmark.
# Without this, SDE checks against your real host CPUID and may stop on AVX-512
# instructions such as vmovdqu8. Use SDE_CHIP=skx/icx/spr as needed, or
# SDE_CHIP=host to use the host CPUID check.
SDE_CHIP="${SDE_CHIP:-skx}"
BENCH_EXE="${BENCH_EXE:-$CODE_DIR/build/bench}"
KEEP_MIX="${KEEP_MIX:-0}"
# If the benchmark/ASL_SINGLE_CALL path does not recognize an opt, skip that opt
# and continue with the next one instead of stopping the whole run.
SKIP_UNKNOWN_FUNCTION="${SKIP_UNKNOWN_FUNCTION:-1}"
# If an SDE/benchmark error happens for a non-unknown reason, skip that size
# and continue with the next size. Set to 0 if you prefer fail-fast.
SKIP_FAILED_SIZES="${SKIP_FAILED_SIZES:-1}"

resolve_source() {
    local opt="$1"
    local mapping_file="$SCRIPT_DIR/mapping.txt"

    if [[ ! -f "$mapping_file" ]]; then
        echo "ERROR: mapping file not found: $mapping_file" >&2
        echo ""
        return
    fi

    local src
    src=$(awk -v key="$opt" '$1 == key {print $2}' "$mapping_file" | tr -d '\r')

    if [[ -z "$src" ]]; then
        echo "ERROR: no mapping found for opt: [$opt]" >&2
        echo ""
        return
    fi

    if [[ ! -f "$CODE_DIR/$src" ]]; then
        echo "ERROR: mapped source does not exist: [$CODE_DIR/$src]" >&2
        echo ""
        return
    fi

    echo "$src"
}


resolve_bench_mode() {
    local opt="$1"
    local mapping_file="$SCRIPT_DIR/mapping.txt"

    # IMPORTANT: no automatic renaming is done here.
    # The benchmark mode defaults EXACTLY to the opt-list name.
    # Example: aead13054blocks stays aead13054blocks.

    # Optional environment override. This is only used if you explicitly set it.
    # Example:
    #   BENCH_MODE_AEAD13054BLOCKS=some_other_name ./bench/run_iops_fixed.sh aead1305
    local key
    key=$(echo "$opt" | sed -E 's/[^A-Za-z0-9_]/_/g' | tr '[:lower:]' '[:upper:]')
    local env_name="BENCH_MODE_${key}"
    local env_value="${!env_name:-}"
    if [[ -n "$env_value" ]]; then
        echo "$env_value"
        return
    fi

    # Optional third column in bench/mapping.txt:
    #   <opt> <source-file> <benchmark-mode>
    # If omitted, benchmark mode defaults exactly to opt.
    local mapped_mode=""
    if [[ -f "$mapping_file" ]]; then
        mapped_mode=$(awk -v key="$opt" '$1 == key && NF >= 3 {print $3}' "$mapping_file" | tr -d '\r')
    fi
    if [[ -n "$mapped_mode" ]]; then
        echo "$mapped_mode"
        return
    fi

    echo "$opt"
}
generate_asm() {
    local opt="$1"
    local src="$2"
    local asm_file="$3"

    echo "  generating assembly: $asm_file"
    gcc "${COMMON_FLAGS[@]}" "$CODE_DIR/$src" -o "$asm_file"

    if [[ ! -s "$asm_file" ]]; then
        echo "ERROR: assembly file was not generated or is empty: $asm_file" >&2
        return 1
    fi
}

run_sde_for_size() {
    local opt="$1"
    local bench_mode="$2"
    local size="$3"
    local mix_file="$4"
    local bench_out="$5"

    if [[ ! -x "$BENCH_EXE" ]]; then
        echo "ERROR: benchmark executable not found or not executable: $BENCH_EXE" >&2
        echo "Run: make build" >&2
        return 1
    fi

    if ! command -v "$SDE_BIN" >/dev/null 2>&1 && [[ ! -x "$SDE_BIN" ]]; then
        echo "ERROR: Intel SDE not found: $SDE_BIN" >&2
        echo "Set it with e.g.: SDE=/path/to/sde64 ./bench/run_iops_fixed.sh $INPUT" >&2
        return 1
    fi

    # -mix with -iform gives a dynamic instruction mix grouped by instruction form.
    # ASL_SINGLE_CALL is important: it avoids tracing the whole size sweep each time.
    # Select an emulated CPU explicitly when tracing AVX-512 on a host without AVX-512.
    local sde_args=()
    if [[ "$SDE_CHIP" != "host" && -n "$SDE_CHIP" ]]; then
        sde_args+=("-${SDE_CHIP}")
    fi

    set +e
    ASL_SINGLE_CALL=1 "$SDE_BIN" "${sde_args[@]}" -mix -iform -omix "$mix_file" -- "$BENCH_EXE" "$bench_mode" "$size" > "$bench_out" 2>&1
    local status=$?
    set -e

    if [[ $status -ne 0 ]]; then
        echo "ERROR: SDE/benchmark command failed for opt='$opt', bench_mode='$bench_mode', size='$size'." >&2
        echo "Command was:" >&2
        echo "  ASL_SINGLE_CALL=1 $SDE_BIN ${sde_args[*]} -mix -iform -omix $mix_file -- $BENCH_EXE $bench_mode $size" >&2
        echo >&2
        if grep -q "Unknown function name" "$bench_out" 2>/dev/null; then
            echo "The benchmark ASL_SINGLE_CALL path does not recognize this mode." >&2
            echo "This usually means normal main() has an else-if for '$bench_mode'," >&2
            echo "but run_single_call()/get_function() is missing the same case." >&2
            echo "The script will skip this optimization when SKIP_UNKNOWN_FUNCTION=1." >&2
            echo >&2
            echo "Benchmark/SDE output:" >&2
            sed -n '1,80p' "$bench_out" >&2 || true
            return 42
        fi
        echo "Benchmark/SDE output:" >&2
        sed -n '1,80p' "$bench_out" >&2 || true
        return $status
    fi
}


parse_mix_or_asm() {
    local input_file="$1"
    local size="$2"
    local opt="$3"
    local mode="$4"       # dynamic_sde or static_asm
    local tsv_file="${5:-}"

    COUNTED_VECTOR_RE="$COUNTED_VECTOR_RE" \
    COUNTED_SCALAR_RE="$COUNTED_SCALAR_RE" \
    EXCLUDED_RE="$EXCLUDED_RE" \
    SKIP_ZERO_IDIOMS="$SKIP_ZERO_IDIOMS" \
    SKIP_LIKELY_ADDRESS_UPDATES="$SKIP_LIKELY_ADDRESS_UPDATES" \
    IOPS_WEIGHT_DEFAULT="$IOPS_WEIGHT_DEFAULT" \
    IOPS_WEIGHT_VPTERNLOG="$IOPS_WEIGHT_VPTERNLOG" \
    IOPS_WEIGHT_VFMADD="$IOPS_WEIGHT_VFMADD" \
    IOPS_WEIGHT_VFMSUB="$IOPS_WEIGHT_VFMSUB" \
    python3 - "$input_file" "$size" "$opt" "$mode" "$tsv_file" <<'PY'
import csv
import os
import re
import sys
from collections import Counter, defaultdict

input_file = sys.argv[1]
size = int(sys.argv[2])
opt = sys.argv[3]
mode = sys.argv[4]
tsv_file = sys.argv[5]

COUNTED_VECTOR_RE = re.compile(os.environ["COUNTED_VECTOR_RE"], re.I)
COUNTED_SCALAR_RE = re.compile(os.environ["COUNTED_SCALAR_RE"], re.I)
EXCLUDED_RE = re.compile(os.environ["EXCLUDED_RE"], re.I)
SKIP_ZERO_IDIOMS = os.environ.get("SKIP_ZERO_IDIOMS", "1") == "1"
SKIP_LIKELY_ADDRESS_UPDATES = os.environ.get("SKIP_LIKELY_ADDRESS_UPDATES", "0") == "1"

WEIGHTS = {
    "default": int(os.environ.get("IOPS_WEIGHT_DEFAULT", "1")),
    "vpternlog": int(os.environ.get("IOPS_WEIGHT_VPTERNLOG", "1")),
    "vfmadd": int(os.environ.get("IOPS_WEIGHT_VFMADD", "1")),
    "vfmsub": int(os.environ.get("IOPS_WEIGHT_VFMSUB", "1")),
}

ISA_TAGS = {
    "avx", "avx2", "avx512", "avx512f", "avx512vl", "avx512bw", "avx512dq",
    "sse", "sse2", "sse3", "ssse3", "sse4", "sse4.1", "sse4.2", "x87", "base",
}
HEX_RE = re.compile(r"^(?:0x)?[0-9a-f]+$", re.I)
REG_RE = re.compile(r"\b([xyz]mm)(\d+)\b", re.I)
GPR_RE = re.compile(r"\b(?:r(?:1[0-5]|[0-9])[bwd]?|[re]?(?:ax|bx|cx|dx|si|di|bp|sp)|[abcd][lh]|r(?:8|9|10|11|12|13|14|15))\b", re.I)
MEM_WIDTH_RE = re.compile(r"\b(xmmword|ymmword|zmmword)\s+ptr\b", re.I)

VECTOR_WIDTH = {"xmm": 128, "ymm": 256, "zmm": 512}
MEM_WIDTH = {"xmmword": 128, "ymmword": 256, "zmmword": 512}

# Scalar FP instructions carried in xmm registers. They should count as 1 op,
# not as 128 / 64 or 128 / 32 lanes.
SCALAR_FP_SUFFIXES = ("sd", "ss")

def mnemonic_weight(mnemonic: str) -> int:
    m = mnemonic.lower()
    if m.startswith("vpternlog"):
        return WEIGHTS["vpternlog"]
    if m.startswith("vfmadd"):
        return WEIGHTS["vfmadd"]
    if m.startswith("vfmsub"):
        return WEIGHTS["vfmsub"]
    return WEIGHTS["default"]

def is_counted_mnemonic(mnemonic: str) -> bool:
    m = mnemonic.lower()
    if EXCLUDED_RE.match(m):
        return False
    return bool(COUNTED_VECTOR_RE.match(m) or COUNTED_SCALAR_RE.match(m))

def split_operands(operands: str):
    # Good enough for x86 operands in SDE/GCC output: commas separate operands.
    return [o.strip().lower() for o in operands.split(",") if o.strip()]

def register_names(operand_list):
    regs = []
    for op in operand_list:
        regs.extend([m.group(0).lower() for m in REG_RE.finditer(op)])
        regs.extend([m.group(0).lower() for m in GPR_RE.finditer(op)])
    return regs


def is_likely_address_update(mnemonic: str, operands: str) -> bool:
    """Heuristic only: skip obvious pointer/index increments if requested.

    Examples skipped when enabled:
      addq $64, %rsi
      subq $1, %rdx
      incq %rax
      decq %rcx

    This cannot be perfect because optimized assembly does not preserve whether
    a register is a pointer, loop index, or algorithm variable.
    """
    if not SKIP_LIKELY_ADDRESS_UPDATES:
        return False
    m = mnemonic.lower()
    if not re.match(r"^(addq|subq|incq|decq)$", m):
        return False
    ops = [o.replace("%", "").strip().lower() for o in split_operands(operands)]
    if not ops:
        return False
    # One-operand incq/decq on 64-bit GPR.
    if m in {"incq", "decq"} and len(ops) == 1 and re.fullmatch(r"r(?:1[0-5]|[0-9])|(?:rax|rbx|rcx|rdx|rsi|rdi|rbp|rsp)", ops[0]):
        return True
    # Two-operand immediate update of a 64-bit GPR.
    if len(ops) >= 2:
        src, dst = ops[0], ops[-1]
        if re.fullmatch(r"\$?-?(?:0x[0-9a-f]+|[0-9]+)", src) and re.fullmatch(r"r(?:1[0-5]|[0-9])|(?:rax|rbx|rcx|rdx|rsi|rdi|rbp|rsp)", dst):
            return True
    return False

def is_zero_idiom(mnemonic: str, operands: str) -> bool:
    if not SKIP_ZERO_IDIOMS:
        return False
    m = mnemonic.lower()
    if m not in {"xor", "xorl", "xorq", "pxor", "vpxor", "vpxord", "vpxorq", "vxorps", "vxorpd"}:
        return False
    ops = split_operands(operands)
    regs = register_names(ops)
    if len(regs) < 2:
        return False
    # xorl eax,eax or vpxor xmm0,xmm0,xmm0 are clears/assignments.
    return len(set(regs)) == 1

def element_bits(mnemonic: str, operands: str) -> int:
    m = mnemonic.lower()

    # Some instructions have compound suffixes where the final character alone is misleading.
    # Example: vpunpcklwd operates on 16-bit words even though the mnemonic ends in "d".
    if m.startswith(("vpunpck", "punpck")):
        if m.endswith(("lbw", "hbw")):
            return 8
        if m.endswith(("lwd", "hwd")):
            return 16
        if m.endswith(("ldq", "hdq")):
            return 32
        if m.endswith(("lqdq", "hqdq")):
            return 64
    if m.startswith(("vpshuf", "pshuf")):
        if m.endswith("b"):
            return 8
        if m.endswith(("w", "lw", "hw")):
            return 16
        if m.endswith("d"):
            return 32

    # Scalar FP suffixes count as scalar, handled before vector lane division.
    if m.endswith(SCALAR_FP_SUFFIXES):
        return 0

    # Packed floating-point suffixes.
    if m.endswith("pd") or "pd" in m:
        return 64
    if m.endswith("ps") or "ps" in m:
        return 32

    # Integer vector suffix conventions. Put longer/specific patterns first.
    # Examples: vpaddb/vpaddw/vpaddd/vpaddq, vpslld/vpsrlq, vprold/vprorq.
    if re.search(r"(?:b|byte)$", m):
        return 8
    if re.search(r"(?:w|word)$", m):
        return 16
    if re.search(r"(?:q|quad)$", m):
        return 64
    if re.search(r"(?:d|dq|dword)$", m):
        return 32

    # Common crypto/integer default for ChaCha/Poly1305 is 32-bit words.
    return 32

def infer_width_and_lanes(mnemonic: str, operands: str):
    m = mnemonic.lower()
    ops = operands.lower()

    # Scalar FP in xmm registers, e.g. vaddsd, vfmadd231sd.
    if m.endswith(SCALAR_FP_SUFFIXES):
        return "scalar", 0, 1

    widths = []
    for reg, _num in REG_RE.findall(ops):
        widths.append(VECTOR_WIDTH[reg.lower()])
    for mem_width in MEM_WIDTH_RE.findall(ops):
        widths.append(MEM_WIDTH[mem_width.lower()])

    if not widths:
        # Normal scalar integer instruction.
        return "scalar", 0, 1

    width_bits = max(widths)
    ebits = element_bits(m, ops)
    if ebits == 0:
        lanes = 1
    else:
        lanes = max(1, width_bits // ebits)

    if width_bits == 128:
        width_name = "xmm"
    elif width_bits == 256:
        width_name = "ymm"
    elif width_bits == 512:
        width_name = "zmm"
    else:
        width_name = "scalar"
    return width_name, width_bits, lanes

def extract_instruction_from_xdis(line: str):
    if "xdis" not in line.lower():
        return None

    tail = line.split(":", 1)[1] if ":" in line else line
    tokens = tail.strip().split()
    for i, tok in enumerate(tokens):
        t = tok.lower().strip()
        t = t.rstrip(":")
        if t in ISA_TAGS:
            continue
        if HEX_RE.fullmatch(t):
            continue
        if re.fullmatch(r"[a-z][a-z0-9_.]*", t):
            mnemonic = t
            operands = " ".join(tokens[i + 1:])
            return mnemonic, operands
    return None

def extract_instruction_from_asm(line: str):
    # Drop comments and labels.
    line = line.split("#", 1)[0].strip()
    if not line or line.endswith(":") or line.startswith("."):
        return None
    # GCC AT&T assembly: mnemonic operands...
    m = re.match(r"^([a-zA-Z][a-zA-Z0-9_.]*)\s*(.*)$", line)
    if not m:
        return None
    return m.group(1).lower(), m.group(2).strip()

def parse_dynamic_sde(path: str):
    current_execs = 0
    with open(path, "r", errors="ignore") as f:
        for line in f:
            lower = line.lower().strip()
            if lower.startswith("block:"):
                m = re.search(r"executions:\s*([0-9]+)", lower)
                current_execs = int(m.group(1)) if m else 0
                continue
            if not lower.startswith("xdis") or current_execs == 0:
                continue
            inst = extract_instruction_from_xdis(line)
            if inst is not None:
                yield inst[0], inst[1], current_execs

def parse_static_asm(path: str):
    with open(path, "r", errors="ignore") as f:
        for line in f:
            inst = extract_instruction_from_asm(line)
            if inst is not None:
                yield inst[0], inst[1], 1

iter_instructions = parse_dynamic_sde if mode == "dynamic_sde" else parse_static_asm

instr_by_width = Counter()
iops_by_width = Counter()
mnemonic_instr = Counter()
mnemonic_iops = Counter()
parsed_instruction_forms = 0
skipped_zero_idioms = 0

for mnemonic, operands, executions in iter_instructions(input_file):
    mnemonic = mnemonic.lower()
    if not is_counted_mnemonic(mnemonic):
        continue
    if is_zero_idiom(mnemonic, operands):
        skipped_zero_idioms += executions
        continue
    if is_likely_address_update(mnemonic, operands):
        continue

    width_name, width_bits, lanes = infer_width_and_lanes(mnemonic, operands)
    weight = mnemonic_weight(mnemonic)
    iops = executions * lanes * weight

    instr_by_width[width_name] += executions
    iops_by_width[width_name] += iops
    mnemonic_instr[mnemonic] += executions
    mnemonic_iops[mnemonic] += iops
    parsed_instruction_forms += 1

scalar_instr = instr_by_width["scalar"]
xmm_instr = instr_by_width["xmm"]
ymm_instr = instr_by_width["ymm"]
zmm_instr = instr_by_width["zmm"]
vector_instr = xmm_instr + ymm_instr + zmm_instr
total_instr = scalar_instr + vector_instr

scalar_iops = iops_by_width["scalar"]
xmm_iops = iops_by_width["xmm"]
ymm_iops = iops_by_width["ymm"]
zmm_iops = iops_by_width["zmm"]
vector_iops = xmm_iops + ymm_iops + zmm_iops
total_iops = scalar_iops + vector_iops

label = "DYNAMIC" if mode == "dynamic_sde" else "STATIC"
print(f"{label} count for size: {size} bytes")
print(f"{opt}:")
print(f"\t executed_scalar_compute_instructions: {scalar_instr}")
print(f"\t executed_xmm_compute_instructions:    {xmm_instr}")
print(f"\t executed_ymm_compute_instructions:    {ymm_instr}")
print(f"\t executed_zmm_compute_instructions:    {zmm_instr}")
print(f"\t executed_vector_compute_instructions: {vector_instr}")
print(f"\t executed_total_compute_instructions:  {total_instr}")
print(f"\t counted_scalar_iops:                  {scalar_iops}")
print(f"\t counted_xmm_iops:                     {xmm_iops}")
print(f"\t counted_ymm_iops:                     {ymm_iops}")
print(f"\t counted_zmm_iops:                     {zmm_iops}")
print(f"\t counted_vector_iops:                  {vector_iops}")
print(f"\t counted_total_iops:                   {total_iops}")
print(f"\t parsed_counted_instruction_forms:      {parsed_instruction_forms}")
print(f"\t skipped_zero_idiom_executions:         {skipped_zero_idioms}")

if mnemonic_instr:
    print("\t top_counted_mnemonics_by_iops:")
    for mnemonic, iops in mnemonic_iops.most_common(20):
        print(f"\t\t {mnemonic:<18} instr={mnemonic_instr[mnemonic]} iops={iops}")
print()

if tsv_file and mode == "dynamic_sde":
    exists = os.path.exists(tsv_file) and os.path.getsize(tsv_file) > 0
    with open(tsv_file, "a", newline="") as f:
        writer = csv.writer(f, delimiter="\t")
        if not exists:
            writer.writerow([
                "opt", "size_bytes",
                "scalar_instr", "xmm_instr", "ymm_instr", "zmm_instr",
                "vector_instr", "total_instr",
                "scalar_iops", "xmm_iops", "ymm_iops", "zmm_iops",
                "vector_iops", "total_iops",
                "parsed_forms", "skipped_zero_idiom_execs",
            ])
        writer.writerow([
            opt, size,
            scalar_instr, xmm_instr, ymm_instr, zmm_instr,
            vector_instr, total_instr,
            scalar_iops, xmm_iops, ymm_iops, zmm_iops,
            vector_iops, total_iops,
            parsed_instruction_forms, skipped_zero_idioms,
        ])
PY
}

process_one_opt() {
    local opt="$1"

    opt=$(echo "$opt" | tr -d '\r')
    [[ -z "$opt" ]] && return
    [[ "$opt" =~ ^# ]] && return

    local src
    src=$(resolve_source "$opt")

    local summary_file="${OUT_DIR}/${opt}.txt"
    local tsv_file="${OUT_DIR}/${opt}.tsv"

    if [[ -z "$src" ]]; then
        echo "Warning: could not find source file for $opt"
        {
            echo "optimization: $opt"
            echo "source: NOT FOUND"
        } > "$summary_file"
        return
    fi

    local asm_file="${ASM_DIR}/${opt}.s"
    local bench_mode
    bench_mode=$(resolve_bench_mode "$opt")

    echo
    echo "$opt:"
    echo "  source: $src"
    echo "  bench mode: $bench_mode"

    generate_asm "$opt" "$src" "$asm_file"

    : > "$summary_file"
    : > "$tsv_file"

    {
        echo "optimization: $opt"
        echo "source: $src"
        echo "benchmark mode: $bench_mode"
        echo "assembly: $asm_file"
        echo "counted vector regex: $COUNTED_VECTOR_RE"
        echo "counted scalar regex: $COUNTED_SCALAR_RE"
        echo "excluded regex:       $EXCLUDED_RE"
        echo "skip zero idioms:     $SKIP_ZERO_IDIOMS"
        echo "skip addr updates:    $SKIP_LIKELY_ADDRESS_UPDATES"
        echo
        echo "STATIC ASSEMBLY SANITY COUNT"
        echo "This is not the final IOPS value; it just checks which counted operations exist in the .s file."
        echo
    } >> "$summary_file"

    parse_mix_or_asm "$asm_file" 0 "$opt" "static_asm" "" | tee -a "$summary_file"

    {
        echo
        echo "DYNAMIC IOPS BY PLAINTEXT SIZE"
        echo "Computed by Intel SDE dynamic instruction mix."
        echo
    } >> "$summary_file"

    local tmp_dir="${OUT_DIR}/.tmp"
    mkdir -p "$tmp_dir"

    for size in "${SIZES[@]}"; do
        local mix_file
        local bench_out

        if [[ "$KEEP_MIX" == "1" ]]; then
            mix_file="${OUT_DIR}/${opt}_sde_size_${size}.mix"
            bench_out="${OUT_DIR}/${opt}_bench_size_${size}.txt"
        else
            mix_file="$(mktemp "${tmp_dir}/${opt}_size_${size}_mix_XXXXXX")"
            bench_out="$(mktemp "${tmp_dir}/${opt}_size_${size}_bench_XXXXXX")"
        fi

        echo "  dynamic trace size=$size"

        set +e
        run_sde_for_size "$opt" "$bench_mode" "$size" "$mix_file" "$bench_out"
        local run_status=$?
        set -e

        if [[ $run_status -eq 42 ]]; then
            {
                echo
                echo "SKIPPED: benchmark mode '$bench_mode' is unknown in ASL_SINGLE_CALL path."
                echo "Fix by adding this mode to run_single_call()/get_function(), then rebuild."
            } >> "$summary_file"
            if [[ "$KEEP_MIX" != "1" ]]; then
                rm -f "$mix_file" "$bench_out"
            fi
            if [[ "$SKIP_UNKNOWN_FUNCTION" == "1" ]]; then
                echo "  skipping opt '$opt' and continuing with next optimization"
                echo "  summary: $summary_file"
                echo "  tsv:     $tsv_file"
                return 0
            fi
            return 42
        elif [[ $run_status -ne 0 ]]; then
            {
                echo
                echo "SKIPPED SIZE: SDE/benchmark failed for size=$size with status=$run_status."
            } >> "$summary_file"
            if [[ "$KEEP_MIX" != "1" ]]; then
                rm -f "$mix_file" "$bench_out"
            fi
            if [[ "$SKIP_FAILED_SIZES" == "1" ]]; then
                echo "  warning: failed size=$size; continuing with next size"
                continue
            fi
            return "$run_status"
        fi

        parse_mix_or_asm "$mix_file" "$size" "$opt" "dynamic_sde" "$tsv_file" | tee -a "$summary_file"

        if [[ "$KEEP_MIX" != "1" ]]; then
            rm -f "$mix_file" "$bench_out"
        fi
    done

    echo "  summary: $summary_file"
    echo "  tsv:     $tsv_file"
}

echo "Generating assembly and dynamic operation-first IOPS..."
echo "Output:"
echo "  assembly: $ASM_DIR"
echo "  iops:     $OUT_DIR"

declare -a LIST_FILES=()
if [[ "$INPUT" == "all" ]]; then
    LIST_FILES=("$SCRIPT_DIR/aead1305_opt_list.txt" "$SCRIPT_DIR/aead350_opt_list.txt")
else
    LIST_FILES=("$SCRIPT_DIR/${INPUT}_opt_list.txt")
fi

for list_file in "${LIST_FILES[@]}"; do
    if [[ ! -f "$list_file" ]]; then
        echo "ERROR: opt list not found: $list_file" >&2
        exit 1
    fi
    while IFS= read -r opt; do
        set +e
        process_one_opt "$opt"
        opt_status=$?
        set -e
        if [[ $opt_status -ne 0 ]]; then
            echo "Warning: opt '$opt' failed with status $opt_status; continuing with next opt" >&2
        fi
    done < "$list_file"
done

echo
echo "Done."
echo "Assembly files written to: $ASM_DIR"
echo "Dynamic IOPS files written to: $OUT_DIR"
