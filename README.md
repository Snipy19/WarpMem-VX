# WarpMem-VX

**Four-port banked memory controller | SystemVerilog RTL, AXI4 and UVM**

WarpMem-VX is a GPU-inspired, 32 KiB on-chip memory subsystem that lets four independent requesters share eight BRAM banks. Separate read and write address queues absorb bursts at each AXI port. Word interleaving lets requests to different banks progress in parallel, while per-bank round-robin arbitration resolves conflicts between requesters targeting the same bank.

## Results at a glance

| Engineering result | Recorded evidence |
| --- | --- |
| **36 simultaneous outstanding AXI transactions** | V4 mixed read/write test observed 9 per port across 4 ports. All four passed reset recovery. [Test log][mixed-log] |
| **25/25 UVM runs passed** | V6 ran 5 tests across 5 seeds and reported 278,960 transactions, 3,607,812 scoreboard-checked bytes and 0 assertion failures. [Summary][v6-summary] · [Per-run CSV][v6-csv] |
| **100% peak functional coverage** | Every V6 full-test seed reached 100% on the implemented functional coverage model. Mean per-run coverage across the matrix was 87.68%. [Per-run CSV][v6-csv] |
| **9/9 injected RTL faults detected** | V7 quick campaign, including two detections resolved by offline log reclassification. [Mutation results][mutation-summary] · [Provenance][mutation-provenance] |
| **180 MHz target met for the native core** | Post-route Vivado timing at a 5.556 ns period on Artix-7, with +0.039 ns setup WNS. [Timing report][timing] |
| **65/65 X-state checks and 457/457 functional gate-level checks passed** | V9 native-core RTL X-state test and functional netlist simulation. [X-state log][xstate] · [GLS log][gls] |

## RTL architecture

```mermaid
flowchart LR
    A["4 AXI requester ports"] --> Q["4-entry AW and AR queues per port"]
    Q --> E["Per-port burst engine"]
    E --> D["Native request registers and address decode"]
    D --> R["Per-bank round-robin arbiters"]
    R --> M["8 BRAM banks, 1024 × 32 bits each"]
    M --> P["Native response pipeline"]
    P --> E
    E --> B["AXI B and R response channels"]
```

| Design choice | Implementation |
| --- | --- |
| **Queueing** | Each AXI port has independent four-entry AW and AR FIFOs in [`axi_slave_v4.sv`](rtl/axi/axi_slave_v4.sv). The port's burst engine turns accepted commands into native memory beats and returns AXI IDs and responses. |
| **Bank mapping** | Byte address bits `[4:2]` select the bank and `[14:5]` select the row. Sequential 32-bit words rotate through the eight banks. See [`banked_memory.sv`](rtl/banked_memory.sv). |
| **Arbitration and timing** | Each bank independently selects one requester by round robin. The native core registers incoming requests and pipelines BRAM responses, holding them until the requester accepts them. |
| **AXI4 subset** | Four ports with 32-bit data, 4-bit IDs and byte write strobes. Supported transfers are word-aligned `INCR` bursts of 1–16 beats. The burst engine returns `SLVERR` for unsupported burst attributes or a 4 KiB boundary crossing, and `DECERR` for otherwise valid bursts outside the 32 KiB address space. See [`axi_slave.sv`](rtl/axi/axi_slave.sv). |

Start with [`axi_memory_top.sv`](rtl/axi/axi_memory_top.sv) for the AXI subsystem and [`banked_memory.sv`](rtl/banked_memory.sv) for the native core.

## Design verification

Four UVM agents drive and monitor the AXI ports. Virtual sequences coordinate constrained-random and directed traffic. An independent byte-addressed reference model checks data integrity, including partial writes. Drivers, monitors and SystemVerilog assertions check protocol behavior, including response IDs, burst termination and signal stability under backpressure. Functional coverage tracks traffic across ports, operations, banks, burst lengths, strobes and response types.

- **Regression.** Smoke, random, stress, error and full tests ran with seeds `42`, `101`, `202`, `303` and `404`. [Dashboard][v6-dashboard] · [Raw logs][v6-logs]
- **Contention and recovery.** The directed mixed-traffic test exercised simultaneous read/write acceptance, address-channel stalls and reset recovery. [Testbench](tb/axi/tb_axi_mixed.sv) · [Run log][mixed-log]
- **Checker validation.** Fault injection exercised data corruption, bank aliasing, write IDs, read burst termination, response codes, stalled response stability and forward progress. The automated classifier reported seven detections and two inconclusive results. Existing logs supplied evidence for both remaining faults, bringing the result to 9/9 without additional simulation. [Mutation results][mutation-summary] · [Provenance][mutation-provenance]

![WarpMem-VX UVM regression dashboard](docs/images/1_Dashboard1.png)

Read the [UVM top](verification/axi/uvm/tb_axi_uvm.sv), [scoreboard](verification/axi/uvm/env/axi_scoreboard.svh), [coverage model](verification/axi/uvm/env/axi_coverage.svh) and [protocol assertions](verification/axi/uvm/axi_assertions.sv).

## FPGA implementation

The archived Vivado 2025.1 implementation targets **AMD Artix-7 XC7A100T-CSG324-1**. The routed `banked_memory` design met the 5.556 ns clock constraint with **+0.039 ns setup WNS**, **0.000 ns setup TNS** and **+0.194 ns worst hold slack**. The routed utilization report records **1,165 LUTs**, **410 registers**, **8 RAMB36E1 blocks** and **0 DSPs**. These figures apply to the native memory core. [Timing report][timing] · [Utilization report][utilization]

## Run the AXI UVM smoke test

Use PowerShell from the repository root with Vivado 2025.1 installed on Windows. Set `$vivadoBin` to your Vivado `bin` directory. The commands compile and run seed 42 in an ignored build directory.

```powershell
$vivadoBin = 'C:\Xilinx\2025.1\Vivado\bin'
$build = New-Item -ItemType Directory -Force vivado_build/readme-smoke
Push-Location $build.FullName
try {
    $src = '../..'
    $uvm = "$src/verification/axi/uvm"
    & "$vivadoBin/xvlog.bat" -sv -L uvm -i $uvm `
        "$src/rtl/memory_bank.sv" "$src/rtl/banked_memory.sv" `
        "$src/rtl/axi/axi_if.sv" "$src/rtl/axi/axi_fifo.sv" `
        "$src/rtl/axi/axi_slave.sv" "$src/rtl/axi/axi_slave_v4.sv" `
        "$src/rtl/axi/axi_memory_top.sv" `
        "$uvm/axi_uvm_pkg.sv" "$uvm/axi_assertions.sv" "$uvm/tb_axi_uvm.sv"
    if ($LASTEXITCODE -ne 0) { throw 'xvlog failed' }

    & "$vivadoBin/xelab.bat" --relax --timescale 1ns/1ps --mt 2 -L uvm `
        -s tb_axi_uvm_behav tb_axi_uvm
    if ($LASTEXITCODE -ne 0) { throw 'xelab failed' }

    $run = '""{0}\xsim.bat" tb_axi_uvm_behav --runall --sv_seed 42 --testplusarg "UVM_TESTNAME=axi_smoke_test""' -f $vivadoBin
    cmd.exe /d /c $run
    if ($LASTEXITCODE -ne 0) { throw 'xsim failed' }
} finally {
    Pop-Location
}
```

The smoke test reports `SCOREBOARD_PASS`, `TOTAL_TRANSACTIONS=2352`, zero assertion failures and zero UVM errors or fatals.

The archived [V6 regression runner](scripts/v6/regression.py) uses Python 3 and defaults to a Vivado project-generated `tb_axi_uvm_behav` snapshot. To use the standalone build above, point the runner's `SIM_DIR` to `ROOT / "vivado_build" / "readme-smoke"` and match its `XSIM` path to your installation. Run `python scripts/v6/regression.py --mode standard` from the repository root for the 25-run matrix. The [legacy Tcl project](create_project.tcl) configures the native-memory testbench and targets Kintex-7.

## Validation scope

The AXI results cover the implemented subset, and coverage numbers come from the UVM functional coverage model. The timing and functional GLS reports apply to `banked_memory`. Full AXI4 compliance, formal verification and RTL code coverage closure remain open. The [V9 archive tag](https://github.com/Snipy19/WarpMem-VX/tree/v9-original) preserves the historical revisions behind the reports.

## Author

**Dhruv Raj Ghai** · Electronics and Communication Engineering, Thapar Institute of Engineering and Technology

[LinkedIn](https://www.linkedin.com/in/dhruv-raj-ghai-0403591bb/) · [GitHub](https://github.com/Snipy19)

[mixed-log]: reports/v4/axi_mixed_pass.log
[v6-summary]: reports/v6/standard_20261202_031140_741384/regression_summary.json
[v6-csv]: reports/v6/standard_20261202_031140_741384/regression_results.csv
[v6-dashboard]: reports/v6/standard_20261202_031140_741384/verification_dashboard.html
[v6-logs]: reports/v6/standard_20261202_031140_741384/logs/
[mutation-summary]: reports/v7/quick_20261202_035707_391502/reclassified_20261202_041300_471997/mutation_summary.json
[mutation-provenance]: reports/v7/quick_20261202_035707_391502/reclassified_20261202_041300_471997/provenance.json
[timing]: reports/timing_v2_180MHz.rpt
[utilization]: reports/utilization_v2_routed.rpt
[xstate]: reports/v9/xstate_pass.log
[gls]: reports/v9/gls_simulation.log
