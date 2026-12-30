# G6.16 Code Coverage Waivers — neumann_soc (VCS W-2024.09-SP2-8)
Baseline (185 tests, 7 suites): Instance 73.69% | Mod Def 74.31% | Line 88.80% | Branch 82.66%

| Module / Instance | Metric | Reason for Waiver |
|---|---|---|
| `u_uncore.adrdecs.{pwmdec,dtimdec,iromdec,ddr4dec,uncoreramdec}` | Cond, Toggle | Uninstantiated or disabled address decoders in `neumann_soc` config |
| `u_uncore.adrdecs.*` | Toggle | Upper address bits fixed by SoC memory map |
| `u_uncore.plic.plic` (lines 124–125) | Line, Branch, Cond | `P.PLIC_NUM_SRC < 32` parameter-disabled branches |
| `u_uncore.plic.plic` (`PREADY`, `PRDATA[31:15]`, `PADDR[24:22,20]`) | Toggle | Constant `PREADY=1` and unused upper register/address bits |
| `u_core.id_stage_i.controller_i` (`* -> RESET`) | FSM | Single power-on reset per test; mid-state async reset waived |
| `u_core.id_stage_i.controller_i` (`fetch_enable_i`, `ebrk_insn_i`) | Toggle, Cond | `fetch_enable_i` tied active in SoC; JTAG debug/ebreak not enabled |
| `u_uncore.bootrom.bootrom.memory` (`rom1p1r`) | Line, Branch | Read-only memory; simulation-only init/write paths unreachable |
| `u_uncore.uartgen...inputsync`, `u_rst` (`rst_sync`) | Toggle, Cond | 100% Line covered; unused synchronizer width/polarity config |
## Deferred Follow-Up (G6.5)
- `plic_apb` lines 128 & 132 (`PLIC_CLAIMCOMPLETE0/1` with `ID=0` and `>= 64`): Deferred because `cdsl19` does not have a native RISC-V GCC toolchain installed to recompile `verification/soc_level/Test_periph_irq/programs/irq.c`. Prebuilt hex files remain in sync with source.

## Skipped / Deferred Notes
- `Test_arch/C-cebreak-01` (built, intentionally skipped per `Test_arch/README.md` and `tests.py`): requires a trap handler with `mscratch`/`mtval`; on this core `EBREAK` enters debug mode.
- `plic_apb` lines 128 & 132 (`PLIC_CLAIMCOMPLETE0/1` with `ID=0` and `>= 64`, G6.5): deferred because `cdsl19` has no native RISC-V GCC toolchain installed to recompile `irq.c`.
