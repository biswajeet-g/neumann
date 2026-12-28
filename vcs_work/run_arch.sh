#!/usr/bin/env bash
set -u

mkdir -p vcs_work/arch_sigs vcs_work/logs/arch

PASS=0
FAIL=0

while read -r name kind; do
    [ -z "$name" ] && continue

    log="vcs_work/logs/arch/${name}.log"
    sig="vcs_work/arch_sigs/${name}.sig"

    suite="${name%%-*}"     # I, C, or Zifencei
    ref_base="${name#*-}"   # e.g., add-01, cadd-01, Fencei
    ref="verification/soc_level/Test_arch/riscv-arch-test/rv32i_m/${suite}/references/${ref_base}.reference_output"

    ./vcs_work/simv_arch -no_save \
        +ROM=verification/soc_level/Test_arch/build/rom.hex \
        +IRAM="verification/soc_level/Test_arch/build/${name}_iram.hex" \
        +DRAM="verification/soc_level/Test_arch/build/${name}_dram.hex" \
        +SIG="$sig" \
        +NAME="$name" \
        -l "$log" > /dev/null 2>&1

    if grep -q "RESULT: DONE" "$log" && [ -f "$ref" ] && diff -q "$sig" "$ref" > /dev/null; then
        echo "[PASS] $name ($kind)"
        PASS=$((PASS + 1))
    else
        echo "[FAIL] $name ($kind)  -> check $log"
        FAIL=$((FAIL + 1))
    fi
done < verification/soc_level/Test_arch/build/manifest.txt

echo "----------------------------------------"
echo "SUMMARY: $PASS passed, $FAIL failed"