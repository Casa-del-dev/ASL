"""
Usage:
gdb --nx -q --args ./build/main aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
(gdb) set startup-with-shell off
(gdb) set pagination off
(gdb) source bench/gdb_count_instructions.py
(gdb) count-func-insts chacha20_poly1305_aead_opt_intrinsics
(gdb) quit
"""

from __future__ import annotations

import re
import sys
from collections import OrderedDict

import gdb

_ADDRESS_RE = re.compile(r"\b(0x[0-9a-fA-F]+)\b")

# -------------------------------------------------------------------------
# IOPs Dictionary 
# Any instruction NOT in this list defaults to 0 IOPs
# Vector baseline is set for 256-bit AVX2 (ymm) registers.
# -------------------------------------------------------------------------
IOPS_WEIGHTS = {
    # --- Scalar Arithmetic & Logic (1 IOP) ---
    "add": 1, "addl": 1, "sub": 1, "subl": 1,
    "and": 1, "andl": 1, "or": 1, "orl": 1,
    "xor": 1, "xorl": 1, "not": 1, "notl": 1,
    "shl": 1, "shr": 1, "rol": 1, "ror": 1,
    "mul": 1, "imul": 1, "div": 1, "idiv": 1,
    "adc": 1, "sbb": 1, "cmp": 1, "test": 1,
    "mulq": 1,

    # --- Vector Math (32-bit elements, 256-bit total = 8 IOPs) ---
    "vpaddd": 8, "vpsubd": 8, 
    "vpslld": 8, "vpsrld": 8, "vpsrad": 8,
    "vpcmpeqd": 8,
    
    # --- Vector Bitwise (Applied across whole 256-bit register = 8 IOPs) ---
    "vpxor": 8, "vpor": 8, "vpand": 8, "vpandn": 8,

    # --- Vector Math (64-bit elements, 256-bit total = 4 IOPs) ---
    "vpaddq": 4, "vpsubq": 4,
    "vpsllq": 4, "vpsrlq": 4,
}

def _print_report(function_name: str, instructions: dict, output_file: str | None = None) -> None:
    f = open(output_file, "w") if output_file else sys.stdout
    
    try:
        f.write("\n" + "="*85 + "\n")
        f.write(f" INSTRUCTION & IOP EXECUTION COUNTS FOR: {function_name}\n")
        f.write("="*85 + "\n")
        
        total_insts = 0
        total_iops = 0
        uncounted_mnemonics = set()
        
        for addr, info in instructions.items():
            count = info["hits"]
            if count == 0:
                continue # Skip printing instructions that were never hit via branches
                
            total_insts += count
            iops_per_hit = info["iops"]
            mnemonic = info["mnemonic"]
            address_total_iops = iops_per_hit * count
            total_iops += address_total_iops
            
            if iops_per_hit == 0:
                uncounted_mnemonics.add(mnemonic)
                
            f.write(f"  {info['addr_str']}  [{info['text']:<35}] -> Exec: {count:<6} | IOPs/hit: {iops_per_hit:<2} | Total IOPs: {address_total_iops}\n")
            
        f.write("-" * 85 + "\n")
        f.write(f" Total instructions executed : {total_insts}\n")
        f.write(f" Total IOPs performed        : {total_iops}\n")
        
        if uncounted_mnemonics:
            f.write("\n Unique Executed Instructions (0 IOPs):\n")
            f.write("  " + ", ".join(sorted(uncounted_mnemonics)) + "\n")
            
        f.write("="*85 + "\n\n")
        
        if output_file:
            print(f"[*] Clean report successfully saved to {output_file}")
            
    finally:
        if output_file:
            f.close()


class CountFunctionInstructions(gdb.Command):
    """Count instruction executions using high-speed Python single-stepping."""

    def __init__(self) -> None:
        super().__init__("count-func-insts", gdb.COMMAND_USER)

    def invoke(self, arg: str, from_tty: bool) -> None:
        argv = gdb.string_to_argv(arg)
        if len(argv) < 1 or len(argv) > 2:
            raise gdb.GdbError("usage: count-func-insts FUNCTION_NAME [OUTPUT_FILE]")

        function_name = argv[0]
        output_file = argv[1] if len(argv) == 2 else None

        print("[*] Launching program to initialize memory layout...")
        gdb.execute("tbreak main", to_string=True)
        gdb.execute("run", to_string=True)

        print(f"[*] Pre-decoding memory map for {function_name}...")
        try:
            disassembly = gdb.execute(f"disassemble {function_name}", to_string=True)
        except gdb.error as exc:
            raise gdb.GdbError(f"unable to disassemble {function_name}: {exc}") from exc

        instructions = OrderedDict()
        for line in disassembly.splitlines():
            match = _ADDRESS_RE.search(line)
            if not match:
                continue
                
            addr_str = match.group(1)
            addr = int(addr_str, 16)
            
            parts = line.split(":\t")
            insn_text = parts[1].strip() if len(parts) > 1 else parts[0].strip()
            
            mnemonic = insn_text.split()[0].strip()
            base_iops = IOPS_WEIGHTS.get(mnemonic, 0)
            
            if base_iops > 1:
                insn_lower = insn_text.lower()
                if "xmm" in insn_lower:
                    base_iops //= 2
                elif "zmm" in insn_lower:
                    base_iops *= 2
                    
            instructions[addr] = {
                "addr_str": addr_str,
                "text": insn_text,
                "mnemonic": mnemonic,
                "iops": base_iops,
                "is_call": mnemonic.startswith("call"),
                "is_ret": mnemonic.startswith("ret"),
                "hits": 0
            }

        if not instructions:
            raise gdb.GdbError(f"No instructions found for {function_name}")

        # Get the exact first memory address of the function
        first_address = list(instructions.keys())[0]

        print(f"[*] Driving CPU to function entry point...")
        gdb.execute(f"tbreak *{first_address}", to_string=True)
        gdb.execute("continue", to_string=True)

        print(f"[*] Tracer engaged! Single-stepping through the encryption pass. Please wait...")
        
        while True:
            try:
                pc = int(gdb.parse_and_eval("$pc"))
            except gdb.error:
                break # Process exited unexpectedly
                
            if pc not in instructions:
                # We jumped or stepped completely outside the function boundaries (e.g. stack check fail)
                break
                
            insn_info = instructions[pc]
            insn_info['hits'] += 1
            
            if insn_info['is_ret']:
                # The function is returning. Execute the return and break the loop.
                gdb.execute("stepi", to_string=True)
                break
            elif insn_info['is_call']:
                # Do NOT trace into sub-functions or libc. Step completely over them.
                gdb.execute("nexti", to_string=True)
            else:
                # Normal instruction, take one step forward
                gdb.execute("stepi", to_string=True)
                
        print(f"[*] Function execution complete. Generating report for one full pass...")
        _print_report(function_name, instructions, output_file)


CountFunctionInstructions()