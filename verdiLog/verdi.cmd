simSetSimulator "-vcssv" -exec "vcs_work/simv_hello" -args \
           "-no_save +ROM=sw/boot/rom.hex +IRAM=verification/soc_level/Test_hello/prebuilt/hello_iram.hex +GOLDEN=verification/soc_level/Test_hello/golden/hello.golden"
debImport "-dbdir" "vcs_work/simv_hello.daidir"
debLoadSimResult /home/cdsllab/23BECF84_Wintern/neumann/vcs_work/waves/hello.fsdb
wvCreateWindow
verdiSetActWin -win $_nWave2
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiSetActWin -dock widgetDock_<Inst._Tree>
wvZoomIn -win $_nWave2
verdiSetActWin -win $_nWave2
wvZoomAll -win $_nWave2
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_hello"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_bd"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_bg"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_core"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_bg"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_bi"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_bd"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_bg"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_bi"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_dbg/u_rx"
wvGetSignalSetScope -win $_nWave2 "/tb_hello"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_core"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_bd"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_bg"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_bi"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_core"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_dbg"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_dram"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_ebu"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_rst"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_uncore"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_core"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_dbg"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_dram"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_uncore"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_rst"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_irq"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_ebu"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_dram"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_dbg"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_core"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_bi"
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_hello/clk} -height 16 \
{/tb_hello/dut/u_core/alu_operand_a_ex\[31:0\]} -height 16 \
{/tb_hello/dut/u_core/alu_operand_b_ex\[31:0\]} -height 16 \
{/tb_hello/dut/u_core/alu_adder_result_ex\[31:0\]} -height 16 \
{/tb_hello/dut/u_core/clk_i} -height 16 \
{/tb_hello/dut/u_rst/rst_ni} -height 16 \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 6 )} 
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/tb_hello/clk} -height 16 \
{/tb_hello/dut/u_core/alu_operand_a_ex\[31:0\]} -height 16 \
{/tb_hello/dut/u_core/alu_operand_b_ex\[31:0\]} -height 16 \
{/tb_hello/dut/u_core/alu_adder_result_ex\[31:0\]} -height 16 \
{/tb_hello/dut/u_core/clk_i} -height 16 \
{/tb_hello/dut/u_rst/rst_ni} -height 16 \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 6 )} 
wvSetPosition -win $_nWave2 {("G1" 6)}
wvGetSignalClose -win $_nWave2
wvZoomAll -win $_nWave2
wvZoomAll -win $_nWave2
wvZoomAll -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvZoomIn -win $_nWave2
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/tb_hello"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut"
wvGetSignalSetScope -win $_nWave2 "/tb_hello/dut/u_bi"
wvSearchPrev -win $_nWave2
wvSearchNext -win $_nWave2
wvZoomAll -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G1" 2 )} 
wvSetPosition -win $_nWave2 {("G1" 2)}
wvExpandBus -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 38)}
wvSelectSignal -win $_nWave2 {( "G1" 28 )} 
wvSelectSignal -win $_nWave2 {( "G1" 28 )} 
debExit
