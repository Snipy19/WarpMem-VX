# WarpMem-VX

**Four-port banked memory controller | SystemVerilog RTL, AXI4 and UVM**

WarpMem-VX is a GPU-inspired, 32 KiB on-chip memory subsystem that lets four independent requesters share eight BRAM banks. Separate read and write address queues absorb bursts at each AXI port. Word interleaving lets requests to different banks progress in parallel, while per-bank round-robin arbitration resolves conflicts between requesters targeting the same bank.

[RTL architecture](#rtl-architecture) · [AXI waveforms](#axi-transaction-waveforms) · [Verification and coverage](#design-verification) · [FPGA implementation](#fpga-implementation) · [Run the smoke test](#run-the-axi-uvm-smoke-test)

## Results at a glance

| Engineering result | Recorded evidence |
| --- | --- |
| **36 simultaneous outstanding AXI transactions** | V4 mixed read/write test observed 9 per port across 4 ports. All four passed reset recovery. [Test log][mixed-log] |
| **25/25 UVM runs passed** | V6 ran 5 tests across 5 seeds and reported 278,960 transactions, 3,607,812 scoreboard-checked bytes and 0 assertion failures. [Summary][v6-summary] · [Per-run CSV][v6-csv] |
| **100% peak functional coverage** | Every V6 full-test seed reached 100% on the implemented functional coverage model. Mean per-run coverage across the matrix was 87.68%. [Per-run CSV][v6-csv] |
| **9/9 injected RTL faults detected** | V7 quick campaign, including two detections resolved by offline log reclassification. [Mutation results][mutation-summary] · [Provenance][mutation-provenance] |
| **180 MHz target met for the native core** | Post-route Vivado timing at a 5.556 ns period on Artix-7, with +0.039 ns setup WNS. [Timing report][timing] |
| **65/65 X-state checks and 457/457 functional gate-level checks passed** | V9 native-core RTL X-state test and functional netlist simulation. [X-state log][xstate] · [GLS log][gls] |

[![V6 dashboard showing regression pass rate, traffic, functional coverage and assertion results](docs/images/1_Dashboard1.png)](docs/images/1_Dashboard1.png)

*V6 regression overview. Select any screenshot in this README to open its original at full resolution.*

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

### Vivado RTL schematic

[![Vivado RTL schematic of the WarpMem-VX memory subsystem](docs/images/09_rtl_schematic.png.png)](docs/images/09_rtl_schematic.png.png)

*Elaborated RTL view of the memory subsystem.*

<details>
<summary>View the native core block diagram</summary>

[![Native memory core block diagram showing four request ports, eight arbiters and eight banks](docs/architecture.svg)](docs/architecture.svg)

</details>

## AXI transaction waveforms

### Write bursts

[![XSim waveform showing AXI AW, W and B channels](docs/images/06_axi_write_waveform.png.png)](docs/images/06_axi_write_waveform.png.png)

*Write address acceptance on AW, data and byte strobes on W, and completion on B.*

### Read and write traffic overview

[![XSim traffic overview showing write channel activity and the read transaction ID](docs/images/07_axi_read_waveform.png.png)](docs/images/07_axi_read_waveform.png.png)

*The wider capture shows AXI write activity alongside the read address ID (`ARID`). The directed outstanding-transaction log records read queue depth and address stalls for all four ports.* [Test log](reports/v4/axi_outstanding_pass.log)

### Multiple outstanding bursts

[![XSim waveform showing AXI traffic with multiple outstanding requests](docs/images/08_outstanding_transactions.png.png)](docs/images/08_outstanding_transactions.png.png)

*The directed mixed-traffic test reached 36 outstanding transactions across four ports, exercised address stalls and passed reset recovery on all four.* [Testbench](tb/axi/tb_axi_mixed.sv) · [Run log][mixed-log]

## Design verification

Four UVM agents drive and monitor the AXI ports. Virtual sequences coordinate constrained-random and directed traffic. An independent byte-addressed reference model checks data integrity, including partial writes. Drivers, monitors and SystemVerilog assertions check protocol behavior, including response IDs, burst termination and signal stability under backpressure. Functional coverage tracks traffic across ports, operations, banks, burst lengths, strobes and response types.

- **Regression.** Smoke, random, stress, error and full tests ran with seeds `42`, `101`, `202`, `303` and `404`. [Dashboard][v6-dashboard] · [Raw logs][v6-logs]
- **Checker validation.** Fault injection exercised data corruption, bank aliasing, write IDs, read burst termination, response codes, stalled response stability and forward progress. The automated classifier reported seven detections and two inconclusive results. Existing logs supplied evidence for both remaining faults, bringing the result to 9/9 without additional simulation. [Mutation results][mutation-summary] · [Provenance][mutation-provenance]

### Functional coverage by test

[![Bar chart showing V6 mean functional coverage for smoke, random, stress, error and full tests](docs/images/1_Dashboard2.png)](docs/images/1_Dashboard2.png)

*Each bar shows mean functional coverage across five seeds for one test. The full test reached 100% on every seed. The stress test targets contention and backpressure within the same coverage model.*

<details>
<summary>Per-seed results and full-test transcript</summary>

[![Detailed V6 regression matrix with one row per test and seed](docs/images/1_Dashboard3.png)](docs/images/1_Dashboard3.png)

*Per-run status, coverage, scoreboard-checked bytes and simulator runtime.* [CSV][v6-csv]

[![XSim UVM full-test output showing scoreboard pass and per-port assertion results](docs/images/10_uvm_simulation_results.png.png)](docs/images/10_uvm_simulation_results.png.png)

*Full-test transcript with the scoreboard verdict and four per-port assertion summaries.* [Full-test log][full-log]

[![V6 dashboard notes defining coverage, assertion counts and transaction totals](docs/images/1_Dashboard4.png)](docs/images/1_Dashboard4.png)

</details>

Read the [UVM top](verification/axi/uvm/tb_axi_uvm.sv), [scoreboard](verification/axi/uvm/env/axi_scoreboard.svh), [coverage model](verification/axi/uvm/env/axi_coverage.svh) and [protocol assertions](verification/axi/uvm/axi_assertions.sv).

## FPGA implementation

The archived Vivado 2025.1 implementation targets **AMD Artix-7 XC7A100T-CSG324-1**. The routed `banked_memory` design met the 5.556 ns clock constraint with **+0.039 ns setup WNS**, **0.000 ns setup TNS** and **+0.194 ns worst hold slack**. The routed utilization report records **1,165 LUTs**, **410 registers**, **8 RAMB36E1 blocks** and **0 DSPs**. These figures apply to the native memory core. [Timing report][timing] · [Utilization report][utilization]

### Post-route timing

[![Vivado routed timing summary with positive setup and hold slack](docs/images/04_timing_summary.png.png)](docs/images/04_timing_summary.png.png)

*Vivado timing summary for the 5.556 ns native-core clock constraint.*

### Resource utilization

[![Vivado hierarchical utilization showing LUTs, registers and BRAM by bank](docs/images/05_resource_utilization.png.png)](docs/images/05_resource_utilization.png.png)

*Each memory bank maps to one 36 Kb BRAM block.*

<details>
<summary>View FPGA device layout and synthesized netlist</summary>

[![Vivado FPGA device view showing implementation placement](docs/images/02_FPGA.png.png)](docs/images/02_FPGA.png.png)

*Vivado device view showing implementation placement.*

[![Vivado synthesized netlist showing BRAM and supporting logic](docs/images/03_synthesized_netlist.png.png)](docs/images/03_synthesized_netlist.png.png)

*Synthesized netlist view of the native memory core.*

</details>

## X-state and gate-level verification

### X-state simulation

The V9 RTL test completed 65 checks of native-core behavior, including reset outputs, unwritten memory, partial writes and invalid accesses. [Testbench](tb/v9/tb_xstate.sv) · [Run log][xstate]

[![XSim X-state transcript for reset, unwritten memory and byte-strobe checks](docs/images/12_xstate_verification.png.png)](docs/images/12_xstate_verification.png.png)

### Functional gate-level simulation

The native-core functional netlist passed 457 checks in XSim. [Testbench](tb/v9/tb_gls.sv) · [Netlist](reports/v9/banked_memory_funcsim.v) · [Run log][gls]

[![XSim functional gate-level simulation log showing GLS_PASS and 457 checks](docs/images/13_gate_level_simulation.png.png)](docs/images/13_gate_level_simulation.png.png)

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

## Repository map

| Location | Contents |
| --- | --- |
| [`rtl/`](rtl/) | Native memory core, AXI wrapper, burst engines and FIFOs |
| [`verification/axi/uvm/`](verification/axi/uvm/) | AXI agents, virtual sequences, scoreboard, functional coverage and assertions |
| [`tb/`](tb/) | Directed native and AXI tests, X-state test and functional GLS test |
| [`scripts/`](scripts/) | Regression, dashboard and mutation automation |
| [`reports/`](reports/) | Archived timing, utilization and simulation evidence |

## Validation scope

The AXI results cover the implemented subset, and coverage numbers come from the UVM functional coverage model. The timing and functional GLS reports apply to `banked_memory`. Full AXI4 compliance, formal verification and RTL code coverage closure remain open. The [V9 archive tag](https://github.com/Snipy19/WarpMem-VX/tree/v9-original) preserves the historical revisions behind the reports.

## Author

**Dhruv Raj Ghai** · Electronics and Communication Engineering, Thapar Institute of Engineering and Technology

[LinkedIn](https://www.linkedin.com/in/dhruv-raj-ghai-0403591bb/) · [GitHub](https://github.com/Snipy19)

[mixed-log]: reports/v4/axi_mixed_pass.log
[v6-summary]: reports/v6/standard_20261202_031140_741384/regression_summary.json
[v6-csv]: reports/v6/standard_20261202_031140_741384/regression_results.csv
[v6-dashboard]: reports/v6/standard_20261202_031140_741384/verification_dashboard.html
[full-log]: reports/v6/standard_20261202_031140_741384/logs/axi_full_test_seed42.log
[v6-logs]: reports/v6/standard_20261202_031140_741384/logs/
[mutation-summary]: reports/v7/quick_20261202_035707_391502/reclassified_20261202_041300_471997/mutation_summary.json
[mutation-provenance]: reports/v7/quick_20261202_035707_391502/reclassified_20261202_041300_471997/provenance.json
[timing]: reports/timing_v2_180MHz.rpt
[utilization]: reports/utilization_v2_routed.rpt
[xstate]: reports/v9/xstate_pass.log
[gls]: reports/v9/gls_simulation.log
