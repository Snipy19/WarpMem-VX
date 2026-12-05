
# WarpMem-VX

### GPU-Inspired Multi-Master AXI4 Memory Architecture & Verification

![SystemVerilog](https://img.shields.io/badge/HDL-SystemVerilog-blue)
![UVM](https://img.shields.io/badge/Verification-UVM-green)
![AXI4](https://img.shields.io/badge/Protocol-AXI4-orange)
![Regression](https://img.shields.io/badge/Regression-25%2F25_Passed-brightgreen)
![Coverage](https://img.shields.io/badge/Peak_Functional_Coverage-100%25-brightgreen)
![FPGA](https://img.shields.io/badge/FPGA-Artix--7-red)
![Python](https://img.shields.io/badge/Automation-Python-blue)

## Overview

WarpMem-VX is a GPU-inspired multi-master banked memory
subsystem designed to explore parallel memory access,
hardware arbitration, AXI4 transactions and advanced
functional verification methodologies.

The project combines synthesizable SystemVerilog RTL with
a reusable UVM verification environment, assertion-based
verification, constrained-random stimulus, functional
coverage, automated regression and RTL mutation testing.

The architecture was developed incrementally, progressing
from a native banked memory controller to an AXI4-based
subsystem with multiple outstanding transactions.

## Key Results

| Metric | Recorded Result |
|---|---:|
| Master ports | 4 |
| Memory banks | 8 |
| Memory capacity | 32 KiB |
| Data width | 32 bits |
| Peak outstanding transactions per port | 9 |
| Native memory-core timing closure | 180 MHz |
| Worst Negative Slack | +0.039 ns |
| UVM regression runs | 25/25 passed |
| Verified transactions | 278,960 |
| Scoreboard-checked bytes | 3,607,812 |
| Peak functional coverage | 100% |
| Mean per-run functional coverage | 87.68% |
| Assertion instance-runs | 1,000 |
| Assertion failures | 0 |
| Final mutation classification | 9/9 detected |
| X-state verification checks | 65/65 passed |
| Native-core functional GLS checks | 457/457 passed |

Results are derived from archived simulation and
implementation reports across the corresponding validated
development milestones.

## Hardware Architecture

![Architecture](docs/architecture.svg)

The subsystem integrates four master-facing AXI interfaces
with a shared eight-bank memory architecture.

### Architectural Features

- Four independent master-facing interfaces
- Eight parallel memory banks
- Per-bank round-robin arbitration
- Pipelined memory request and response handling
- Independent read and write address FIFOs
- AXI4 INCR burst support
- Transaction ID handling
- Multiple outstanding transactions
- Byte-level write strobes
- Ready/valid flow control
- Address validation and error responses
- Reset recovery and backpressure handling

### Architecture Specifications

| Parameter | Configuration |
|---|---|
| Master ports | 4 |
| Memory banks | 8 |
| Bank depth | 1,024 words |
| Data width | 32 bits |
| Address width | 32 bits |
| AXI ID width | 4 bits |
| Total memory capacity | 32 KiB |
| Supported burst type | INCR |
| Supported burst length | 1–16 beats |
| Arbitration | Round robin |
| AW/AR FIFO depth | 4 entries each |

The AXI implementation supports a defined protocol subset
and is not presented as a certified full AXI4 implementation.

## RTL Design

The RTL is organized into modular components responsible
for memory access, address decoding, transaction buffering,
arbitration and response generation.

| Module | Responsibility |
|---|---|
| `banked_memory.sv` | Multi-master banked memory controller |
| `memory_bank.sv` | Individual memory bank |
| `mem_if.sv` | Native memory interface |
| `axi_if.sv` | AXI interface definitions |
| `axi_fifo.sv` | Transaction buffering |
| `axi_slave.sv` | AXI slave implementation |
| `axi_slave_v4.sv` | Extended outstanding transaction support |
| `axi_memory_top.sv` | AXI memory subsystem integration |

## UVM Verification Environment

The verification environment follows a reusable,
transaction-level UVM architecture.

```mermaid
flowchart TD
    A[UVM Test] --> B[Virtual Sequence]
    B --> C[Virtual Sequencer]
    C --> D[AXI Agents x4]
    D --> E[Sequencers]
    E --> F[Drivers]
    F --> G[AXI Virtual Interfaces]
    G --> H[DUT]
    G --> I[Monitors]
    I --> J[Reference Scoreboard]
    I --> K[Functional Coverage]
    H --> L[Protocol Assertions]
    J --> M[Verification Results]
    K --> M
    L --> M
```

### Verification Components

- Randomizable AXI transaction objects
- Configurable UVM agents
- Drivers and monitors
- Transaction sequencers
- Virtual sequences and virtual sequencers
- Independent byte-level reference memory
- Self-checking scoreboard
- Functional coverage collectors
- SystemVerilog protocol assertions
- Automated regression execution and analysis

## Verification Methodology

| Test | Verification Objective |
|---|---|
| Smoke | Basic read/write functionality |
| Random | Constrained-random memory traffic |
| Stress | Concurrent traffic and contention |
| Error | Invalid requests and error responses |
| Full | Combined verification scenarios |

The standard regression executed five test categories
using five deterministic random seeds:

`42`, `101`, `202`, `303`, `404`

### Regression Results

| Metric | Result |
|---|---:|
| Total simulation runs | 25 |
| Passed | 25 |
| Failed | 0 |
| Pass rate | 100% |
| Verified transactions | 278,960 |
| Checked bytes | 3,607,812 |
| Assertion failures | 0 |

[Regression summary](reports/v6/standard_20261202_031140_741384/regression_summary.json)
|
[Detailed CSV results](reports/v6/standard_20261202_031140_741384/regression_results.csv)
|
[Verification dashboard](reports/v6/standard_20261202_031140_741384/verification_dashboard.html)

![UVM Simulation](docs/images/10_uvm_simulation_results.png.png)

## Functional Coverage

Functional coverage is used to evaluate the exercised
transaction scenarios and memory access behavior.

The full test achieved 100% functional coverage under
the implemented coverage model.

| Coverage Metric | Result |
|---|---:|
| Maximum per-run functional coverage | 100% |
| Mean per-run functional coverage | 87.68% |
| Minimum per-run functional coverage | 69.71% |

Functional coverage is distinct from simulator-instrumented
RTL statement, branch, toggle and FSM coverage.

### Regression Dashboard

![Dashboard](docs/images/1_Dashboard1.png)

![Coverage Dashboard](docs/images/1_Dashboard2.png)

![Verification Analysis](docs/images/1_Dashboard3.png)

![Regression Analysis](docs/images/1_Dashboard4.png)

## RTL Mutation Testing

Mutation testing evaluates whether the verification
environment can identify intentionally injected RTL faults.

| Mutation | Injected Fault | Final Classification |
|---|---|---|
| M1 | Byte strobe corruption | Detected |
| M2 | Read data corruption | Detected |
| M3 | Memory bank aliasing | Detected |
| M4 | Incorrect BID | Detected |
| M5 | Incorrect RLAST | Detected |
| M6 | Incorrect error response | Detected |
| M7 | Read response instability | Detected |
| M8 | Dropped AR request | Detected |
| M9 | Port starvation | Detected |

**Final reported mutation score: 9/9 (100%).**

The original automated classification detected seven
mutants and marked two as inconclusive. Subsequent offline
analysis of the existing simulation logs identified
verification failure evidence for the remaining two.

No additional simulations were performed during the
reclassification.

Both original and reclassified reports are retained.

[Original mutation results](reports/v7/quick_20261202_035707_391502/mutation_summary.json)

[Final mutation results](reports/v7/quick_20261202_035707_391502/reclassified_20261202_041300_471997/mutation_summary.json)

[Reclassification provenance](reports/v7/quick_20261202_035707_391502/reclassified_20261202_041300_471997/provenance.json)

## FPGA Implementation

The optimized native memory core achieved post-route
timing closure at approximately 180 MHz on Artix-7.

### Resource Utilization

| Resource | Utilization |
|---|---:|
| Slice LUTs | 1,165 |
| Slice Registers | 410 |
| Block RAM | 8 |
| DSP | 0 |
| Clock frequency | 180 MHz |
| WNS | +0.039 ns |

These implementation results apply to the validated
native memory core, rather than the complete AXI/UVM
subsystem.

![FPGA](docs/images/02_FPGA.png.png)

![Synthesized Netlist](docs/images/03_synthesized_netlist.png.png)

### Timing Analysis

![Timing Summary](docs/images/04_timing_summary.png.png)

### Resource Utilization

![Resource Utilization](docs/images/05_resource_utilization.png.png)

## AXI Transaction Verification

### AXI Write Transaction

![AXI Write](docs/images/06_axi_write_waveform.png.png)

### AXI Read Transaction

![AXI Read](docs/images/07_axi_read_waveform.png.png)

### Multiple Outstanding Transactions

![Outstanding Transactions](docs/images/08_outstanding_transactions.png.png)

### RTL Schematic

![RTL Schematic](docs/images/09_rtl_schematic.png.png)

## Advanced Verification

### X-State Verification

Dedicated simulation checks were performed to evaluate
unknown-state handling and signal integrity.

**Recorded result: 65/65 checks passed.**

![X-State Verification](docs/images/12_xstate_verification.png.png)

### Gate-Level Simulation

Post-synthesis functional gate-level simulation was
performed on the native memory core.

**Recorded result: 457/457 checks passed.**

![Gate-Level Simulation](docs/images/13_gate_level_simulation.png.png)

## Project Evolution

| Version | Development Milestone |
|---|---|
| V1 | Baseline multi-bank memory RTL |
| V2 | Pipelining and timing optimization |
| V3 | AXI4 integration |
| V4 | FIFO and outstanding transaction support |
| V5 | Reusable UVM verification environment |
| V6 | Automated multi-seed regression |
| V7 | RTL mutation testing |
| V8 | RTL code coverage investigation |
| V9 | X-state and functional gate-level verification |

Validated historical source snapshots are retained for
traceability and comparison.

## Repository Structure

```text
WarpMem-VX/
├── rtl/
│   ├── axi/
│   ├── banked_memory.sv
│   ├── memory_bank.sv
│   └── mem_if.sv
├── verification/
│   └── axi/uvm/
│       ├── agents/
│       ├── env/
│       ├── sequences/
│       └── tests/
├── tb/
│   ├── axi/
│   └── v9/
├── scripts/
│   ├── v6/
│   └── v7/
├── constraints/
├── docs/
│   └── images/
├── reports/
├── baseline/
├── validated_fifo/
├── validated_transaction/
├── validated_v2/
├── validated_v3/
├── validated_v4/
├── validated_v5/
├── validated_v6/
├── validated_v7/
├── validated_v7_final/
├── validated_v8/
├── validated_v9/
├── create_project.tcl
├── .gitignore
└── README.md
```

## Tools and Technologies

| Category | Technology |
|---|---|
| Hardware description | Verilog, SystemVerilog |
| Verification methodology | UVM, SVA |
| Communication protocol | AXI4 subset |
| FPGA design | AMD Xilinx Vivado |
| Simulation | XSim |
| Automation | Python, Tcl |
| Analysis | CSV, JSON, HTML dashboards |
| Version control | Git, GitHub |

## Getting Started

### Clone the Repository

```bash
git clone https://github.com/Snipy19/WarpMem-VX.git
cd WarpMem-VX
```

### Prerequisites

- AMD Xilinx Vivado with XSim
- SystemVerilog and UVM simulation support
- Python 3
- Appropriate FPGA device support

### Native Memory Simulation

Open Vivado and use the Tcl console:

```tcl
source create_project.tcl
```

The included Tcl script provides the legacy native-memory
project setup. Review the device selection, clock constraint
and source configuration before reproducing a specific
validated implementation.

### Regression and Mutation Testing

The automation scripts are available under:

```text
scripts/v6/regression.py
scripts/v6/dashboard.py
scripts/v7/mutation_runner.py
scripts/v7/mutation_runner_v73.py
```

The archived scripts may require local Vivado installation
paths and compiled simulation snapshots to be configured.

Generated simulator builds are intentionally excluded
from version control.

The archived reports provide evidence of the original
validated runs. A fully portable, clean-clone simulation
workflow remains a future improvement.

## Known Limitations

- The AXI4 implementation supports a defined protocol subset.
- Functional coverage does not imply complete RTL code coverage.
- V8 simulator-instrumented code coverage was attempted but
  encountered an XSim generated-C compilation limitation.
- Formal property verification is not yet completed.
- Native memory-core timing and GLS results are reported
  separately from AXI/UVM regression results.
- Historical regression results correspond to their
  respective validated RTL revisions.
- The original verification plan and project-generation
  scripts require updates for the complete V9 workflow.

## Future Development

- Requirements traceability and verification sign-off
- RTL code coverage and coverage closure
- Formal verification of arbitration and FIFO properties
- Portable simulation and regression workflows
- Additional protocol verification and debugging
- Continuous integration for automated RTL validation

## Author

**Dhruv Raj Ghai**

Electronics and Communication Engineering  
Thapar Institute of Engineering and Technology

[GitHub](https://github.com/Snipy19) |
[LinkedIn](https://www.linkedin.com/in/dhruv-raj-ghai-0403591bb/)

---

WarpMem-VX is an independent hardware architecture
and design verification project focused on parallel
memory subsystems and pre-silicon verification.
    