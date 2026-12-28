simSetSimulator "-vcssv" -exec "vcs_work/simv_bus" -args \
           "-no_save -ucli +ROM=verification/soc_level/Test_bus/prebuilt/rom.hex +IRAM=verification/soc_level/Test_bus/prebuilt/bus_iram.hex +DRAM=verification/soc_level/Test_bus/prebuilt/bus_dram.hex +GOLDEN=verification/soc_level/Test_bus/golden/bus.golden +NAME=bus"
debImport "-dbdir" "vcs_work/simv_bus.daidir"
debLoadSimResult /home/cdsllab/23BECF84_Wintern/neumann/vcs_work/bus_debug.fsdb
wvCreateWindow
verdiSetActWin -win $_nWave2
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_bus"
verdiSetActWin -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_bus/dut/u_core/debug_unit"
wvGetSignalSetScope -win $_nWave2 "/tb_bus/dut/u_core/id_stage_i"
wvSetPosition -win $_nWave2 {("G1" 22)}
wvSetPosition -win $_nWave2 {("G1" 22)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_bus/dut/u_core/debug_unit/clk} -height 16 \
{/tb_bus/dut/u_core/debug_unit/debug_halted_o} -height 16 \
{/tb_bus/dut/u_core/debug_unit/dbg_req_o} -height 16 \
{/tb_bus/dut/u_core/debug_unit/csr_we_o} -height 16 \
{/tb_bus/dut/u_core/debug_unit/dbg_rdata\[31:0\]} -height 16 \
{/tb_bus/dut/u_core/debug_unit/addr_q\[14:0\]} -height 16 \
{/tb_bus/dut/u_core/debug_unit/csr_addr_o\[11:0\]} -height 16 \
{/tb_bus/dut/u_core/debug_unit/csr_rdata_i\[31:0\]} -height 16 \
{/tb_bus/dut/u_core/debug_unit/csr_req_n} -height 16 \
{/tb_bus/dut/u_core/debug_unit/csr_req_o} -height 16 \
{/tb_bus/dut/u_core/debug_unit/csr_req_q} -height 16 \
{/tb_bus/dut/u_core/debug_unit/csr_wdata_o\[31:0\]} -height 16 \
{/tb_bus/dut/u_core/debug_unit/dbg_ack_i} -height 16 \
{/tb_bus/dut/u_core/debug_unit/dbg_cause_n\[5:0\]} -height 16 \
{/tb_bus/dut/u_core/debug_unit/dbg_cause_q\[5:0\]} -height 16 \
{/tb_bus/dut/u_core/debug_unit/dbg_halt} -height 16 \
{/tb_bus/dut/u_core/debug_unit/dbg_resume} -height 16 \
{/tb_bus/dut/u_core/debug_unit/dbg_ssth_n} -height 16 \
{/tb_bus/dut/u_core/debug_unit/dbg_ssth_q} -height 16 \
{/tb_bus/dut/u_core/debug_unit/debug_addr_i\[14:0\]} -height 16 \
{/tb_bus/dut/u_core/debug_unit/debug_gnt_o} -height 16 \
{/tb_bus/dut/u_core/debug_unit/debug_halt_i} -height 16 \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 22 )} 
wvSetPosition -win $_nWave2 {("G1" 22)}
wvSetPosition -win $_nWave2 {("G1" 22)}
wvSetPosition -win $_nWave2 {("G1" 22)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_bus/dut/u_core/debug_unit/clk} -height 16 \
{/tb_bus/dut/u_core/debug_unit/debug_halted_o} -height 16 \
{/tb_bus/dut/u_core/debug_unit/dbg_req_o} -height 16 \
{/tb_bus/dut/u_core/debug_unit/csr_we_o} -height 16 \
{/tb_bus/dut/u_core/debug_unit/dbg_rdata\[31:0\]} -height 16 \
{/tb_bus/dut/u_core/debug_unit/addr_q\[14:0\]} -height 16 \
{/tb_bus/dut/u_core/debug_unit/csr_addr_o\[11:0\]} -height 16 \
{/tb_bus/dut/u_core/debug_unit/csr_rdata_i\[31:0\]} -height 16 \
{/tb_bus/dut/u_core/debug_unit/csr_req_n} -height 16 \
{/tb_bus/dut/u_core/debug_unit/csr_req_o} -height 16 \
{/tb_bus/dut/u_core/debug_unit/csr_req_q} -height 16 \
{/tb_bus/dut/u_core/debug_unit/csr_wdata_o\[31:0\]} -height 16 \
{/tb_bus/dut/u_core/debug_unit/dbg_ack_i} -height 16 \
{/tb_bus/dut/u_core/debug_unit/dbg_cause_n\[5:0\]} -height 16 \
{/tb_bus/dut/u_core/debug_unit/dbg_cause_q\[5:0\]} -height 16 \
{/tb_bus/dut/u_core/debug_unit/dbg_halt} -height 16 \
{/tb_bus/dut/u_core/debug_unit/dbg_resume} -height 16 \
{/tb_bus/dut/u_core/debug_unit/dbg_ssth_n} -height 16 \
{/tb_bus/dut/u_core/debug_unit/dbg_ssth_q} -height 16 \
{/tb_bus/dut/u_core/debug_unit/debug_addr_i\[14:0\]} -height 16 \
{/tb_bus/dut/u_core/debug_unit/debug_gnt_o} -height 16 \
{/tb_bus/dut/u_core/debug_unit/debug_halt_i} -height 16 \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 22 )} 
wvSetPosition -win $_nWave2 {("G1" 22)}
wvGetSignalClose -win $_nWave2
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
srcPrint -paper A4 -color -header "%f - %h @ %t" -file \
         "/home/cdsllab/23BECF84_Wintern/neumann/print.pdf" -win $_nTrace1 \
         -printScope "file" -column 2 -fontSize 10 -lineNum on -indicator off \
         -annot off
debExit
