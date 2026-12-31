#!/usr/bin/env bash
set -euo pipefail

mkdir -p vcs_work/logs/{periph,arch,random}

echo "=== 1/7: Test_hello ==="
./vcs_work/simv_hello_cov -no_save -cm line+cond+fsm+tgl+branch \
    -cm_dir vcs_work/cov_hello.vdb -cm_name hello_cg1 \
    +ROM=sw/boot/rom.hex -l vcs_work/logs/hello_cov_cg1.log > /dev/null

echo "=== 2/7: Test_via_sdc ==="
ln -sf verification/soc_level/Test_via_sdc/prebuilt/flash_gcd.hex firmware.hex
./vcs_work/simv_sdc_cov -no_save -cm line+cond+fsm+tgl+branch \
    -cm_dir vcs_work/cov_sdc.vdb -cm_name sdc_cg1 \
    -l vcs_work/logs/sdc_cov_cg1.log > /dev/null
rm -f firmware.hex

echo "=== 3/7: Test_periph_irq ==="
for f in verification/soc_level/Test_periph_irq/prebuilt/*_iram.hex; do
    base=$(basename "$f" _iram.hex)
    ./vcs_work/simv_periph_cov -no_save -cm line+cond+fsm+tgl+branch \
        -cm_dir vcs_work/cov_periph.vdb -cm_name "periph_${base}_cg1" \
        +ROM=sw/boot/rom.hex +IRAM="$f" \
        +DRAM="verification/soc_level/Test_periph_irq/prebuilt/${base}_dram.hex" \
        +GOLDEN="verification/soc_level/Test_periph_irq/golden/${base}.golden" \
        +NAME="$base" -l "vcs_work/logs/periph/${base}_cov_cg1.log" > /dev/null 2>&1
done

echo "=== 4/7: Test_arch ==="
for f in verification/soc_level/Test_arch/prebuilt/*_iram.hex; do
    base=$(basename "$f" _iram.hex)
    ./vcs_work/simv_arch_cov -no_save -cm line+cond+fsm+tgl+branch \
        -cm_dir vcs_work/cov_arch.vdb -cm_name "arch_${base}_cg1" \
        +ROM=sw/boot/rom.hex +IRAM="$f" \
        +DRAM="verification/soc_level/Test_arch/prebuilt/${base}_dram.hex" \
        +SIG="vcs_work/logs/arch/${base}.sig" \
        +NAME="$base" -l "vcs_work/logs/arch/${base}_cov_cg1.log" > /dev/null 2>&1
done

echo "=== 5/7: Test_random ==="
for f in verification/soc_level/Test_random/prebuilt/*_iram.hex; do
    base=$(basename "$f" _iram.hex)
    ./vcs_work/simv_random_cov -no_save -cm line+cond+fsm+tgl+branch \
        -cm_dir vcs_work/cov_random.vdb -cm_name "rand_${base}_cg1" \
        +ROM=sw/boot/rom.hex +IRAM="$f" \
        +DRAM="verification/soc_level/Test_random/prebuilt/${base}_dram.hex" \
        +SIG="vcs_work/logs/random/${base}.sig" \
        +NAME="$base" -l "vcs_work/logs/random/${base}_cov_cg1.log" > /dev/null 2>&1
done

echo "=== Merging all 7 VDBs ==="
urg -full64 \
    -dir vcs_work/cov_periph.vdb vcs_work/cov_bus.vdb vcs_work/cov_boot.vdb \
         vcs_work/cov_arch.vdb vcs_work/cov_random.vdb vcs_work/cov_sdc.vdb \
         vcs_work/cov_hello.vdb \
    -map neumann_soc -hier vcs_work/waive_hier.cfg -format both \
    -report vcs_work/urgReport_waived -metric line+cond+fsm+tgl+branch

cat vcs_work/urgReport_waived/dashboard.txt
