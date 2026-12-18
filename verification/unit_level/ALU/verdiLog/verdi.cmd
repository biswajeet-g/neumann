wvCreateWindow
verdiSetActWin -win $_nWave2
verdiWindowResize -win $_Verdi_1 "0" "32" "1920" "1027"
wvSetPosition -win $_nWave2 {("G1" 0)}
wvOpenFile -win $_nWave2 \
           {/home/cdsllab/23BECF84_Wintern/neumann/verification/unit_level/ALU/alu_top.vcd.fsdb}
verdiWindowResize -win $_Verdi_1 "0" "32" "1920" "1027"
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiDockWidgetSetCurTab -dock widgetDock_<Decl._Tree>
verdiSetActWin -dock widgetDock_<Decl._Tree>
verdiDockWidgetSetCurTab -dock widgetDock_<Inst._Tree>
verdiSetActWin -dock widgetDock_<Inst._Tree>
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/alu_top"
verdiSetActWin -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 14)}
wvSetPosition -win $_nWave2 {("G1" 14)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/alu_top/dut/adder_ext\[33:0\]} -height 16 \
{/alu_top/dut/adder_in_a\[32:0\]} -height 16 \
{/alu_top/dut/adder_in_b\[32:0\]} -height 16 \
{/alu_top/dut/adder_op_b_negate} -height 16 \
{/alu_top/dut/adder_result\[31:0\]} -height 16 \
{/alu_top/dut/adder_result_o\[31:0\]} -height 16 \
{/alu_top/dut/cmp_result} -height 16 \
{/alu_top/dut/cmp_signed} -height 16 \
{/alu_top/dut/comparison_result_o} -height 16 \
{/alu_top/dut/is_equal} -height 16 \
{/alu_top/dut/is_equal_result_o} -height 16 \
{/alu_top/dut/is_greater_equal} -height 16 \
{/alu_top/dut/operand_a_i\[31:0\]} -height 16 \
{/alu_top/dut/operand_a_rev\[31:0\]} -height 16 \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 14 )} 
wvSetPosition -win $_nWave2 {("G1" 14)}
wvSetPosition -win $_nWave2 {("G1" 14)}
wvSetPosition -win $_nWave2 {("G1" 14)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/alu_top/dut/adder_ext\[33:0\]} -height 16 \
{/alu_top/dut/adder_in_a\[32:0\]} -height 16 \
{/alu_top/dut/adder_in_b\[32:0\]} -height 16 \
{/alu_top/dut/adder_op_b_negate} -height 16 \
{/alu_top/dut/adder_result\[31:0\]} -height 16 \
{/alu_top/dut/adder_result_o\[31:0\]} -height 16 \
{/alu_top/dut/cmp_result} -height 16 \
{/alu_top/dut/cmp_signed} -height 16 \
{/alu_top/dut/comparison_result_o} -height 16 \
{/alu_top/dut/is_equal} -height 16 \
{/alu_top/dut/is_equal_result_o} -height 16 \
{/alu_top/dut/is_greater_equal} -height 16 \
{/alu_top/dut/operand_a_i\[31:0\]} -height 16 \
{/alu_top/dut/operand_a_rev\[31:0\]} -height 16 \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 14 )} 
wvSetPosition -win $_nWave2 {("G1" 14)}
wvGetSignalClose -win $_nWave2
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/alu_top"
wvGetSignalSetScope -win $_nWave2 "/alu_top/dut"
debExit
