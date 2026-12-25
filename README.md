

\# WarpMem-VX



\*\*GPU-Inspired AXI4 Memory Controller | RTL Design \& UVM Verification\*\*



!\[SystemVerilog](https://img.shields.io/badge/HDL-SystemVerilog-blue)

!\[UVM](https://img.shields.io/badge/Verification-UVM-green)

!\[AXI4](https://img.shields.io/badge/Protocol-AXI4-orange)

!\[Regression](https://img.shields.io/badge/Regression-25%2F25\_Passed-brightgreen)



WarpMem-VX is a GPU-inspired, multi-master banked memory subsystem combining synthesizable SystemVerilog RTL with a reusable UVM verification environment.



The project explores parallel memory access, arbitration, AXI burst transactions, outstanding requests and coverage-driven pre-silicon verification.



\## Key Engineering Results



| Metric | Recorded Result |

|---|---:|

| Memory architecture | 4 masters, 8 banks, 32 KiB |

| Outstanding transactions | 36 across four ports |

| Native memory-core timing closure | 180 MHz |

| Post-route WNS | +0.039 ns |

| Verified transactions | 278,960 |

| Multi-seed regression | 25/25 passed |

| Peak functional coverage | 100% |

| Scoreboard-checked bytes | 3,607,812 |

| Assertion failures in V6 regression | 0 |

| RTL mutation faults identified | 9/9 |

| X-state verification | 65/65 passed |

| Native-core functional GLS | 457/457 passed |



!\[Verification Dashboard](docs/images/1\_Dashboard1.png)



\## Hardware Architecture



```mermaid

flowchart TD

&#x20;   A\[Four AXI master-facing ports] --> B\[Independent AW and AR FIFOs]

&#x20;   B --> C\[AXI burst engines]

&#x20;   C --> D\[Address decoding and request pipeline]

&#x20;   D --> E\[Per-bank round-robin arbitration]

&#x20;   E --> F\[Eight independent BRAM banks]

&#x20;   F --> G\[Pipelined response handling]

&#x20;   G --> A

```



\### Design Features



\- Four independent AXI master-facing interfaces

\- Eight 1024 x 32-bit memory banks

\- Independent read and write address FIFOs

\- AXI4 INCR bursts of 1–16 beats

\- Byte-strobe writes and transaction ID handling

\- Round-robin arbitration and pipelined responses

\- Backpressure, address validation and reset recovery



\*\*RTL entry point:\*\* \[`axi\_memory\_top.sv`](rtl/axi/axi\_memory\_top.sv)



!\[RTL Schematic](docs/images/09\_rtl\_schematic.png.png)



\## Design Verification



The SystemVerilog/UVM environment includes:



\- Four configurable agents with drivers, monitors and sequencers

\- Constrained-random transactions and virtual sequences

\- Independent byte-level reference memory and scoreboard

\- Functional coverage, cross coverage and protocol assertions

\- Python-based multi-seed regression and mutation analysis



```mermaid

flowchart TD

&#x20;   A\[UVM Test] --> B\[Virtual Sequencer]

&#x20;   B --> C\[Four AXI Agents]

&#x20;   C --> D\[Drivers]

&#x20;   D --> E\[DUT]

&#x20;   E --> F\[Monitors]

&#x20;   F --> G\[Reference Scoreboard]

&#x20;   F --> H\[Coverage Collector]

&#x20;   E --> I\[Protocol Assertions]

```



\*\*Verification entry point:\*\* \[`tb\_axi\_uvm.sv`](verification/axi/uvm/tb\_axi\_uvm.sv)



\### Regression Results



Five test categories — smoke, random, stress, error and full — were executed across five deterministic seeds.



\[Regression summary](reports/v6/standard\_20261202\_031140\_741384/regression\_summary.json) |

\[Detailed CSV](reports/v6/standard\_20261202\_031140\_741384/regression\_results.csv) |

\[Dashboard](reports/v6/standard\_20261202\_031140\_741384/verification\_dashboard.html)



\### Mutation Testing



Nine RTL faults were evaluated, covering:



\- Byte-strobe and read-data corruption

\- Memory bank aliasing

\- Incorrect transaction IDs and burst termination

\- Incorrect error responses

\- Response instability under backpressure

\- Dropped requests and port starvation



The initial classifier identified seven faults; offline analysis of existing logs resolved two inconclusive classifications to obtain 9/9 detected. No additional simulations were performed during reclassification.



\[Mutation Results](reports/v7/quick\_20261202\_035707\_391502/reclassified\_20261202\_041300\_471997/mutation\_summary.json) |

\[Provenance](reports/v7/quick\_20261202\_035707\_391502/reclassified\_20261202\_041300\_471997/provenance.json)



\## FPGA Implementation



Target: AMD Xilinx Artix-7 XC7A100T



| Resource | Utilization |

|---|---:|

| Slice LUTs | 1,165 |

| Slice Registers | 410 |

| BRAM | 8 |

| DSP | 0 |



The native memory core achieved approximately 180 MHz post-route timing closure.



\[Timing Report](reports/timing\_v2\_180MHz.rpt) |

\[Utilization Report](reports/utilization\_v2\_routed.rpt)



\## Verification Evidence



| Evidence | Report |

|---|---|

| Outstanding transactions | \[Mixed traffic test](reports/v4/axi\_mixed\_pass.log) |

| UVM full test | \[Simulation log](reports/v5/uvm\_full\_pass.log) |

| X-state verification | \[65 passing checks](reports/v9/xstate\_pass.log) |

| Functional gate-level simulation | \[457 passing checks](reports/v9/gls\_simulation.log) |

| Waveforms and screenshots | \[Evidence gallery](docs/images/) |



\## Repository Structure



```text

WarpMem-VX/

├── rtl/              # Synthesizable SystemVerilog RTL

├── verification/     # UVM environment and assertions

├── tb/               # Native, AXI, X-state and GLS tests

├── scripts/          # Regression and mutation automation

├── constraints/      # FPGA timing constraints

├── docs/             # Technical documentation and visuals

├── reports/          # Recorded verification evidence

├── create\_project.tcl

└── README.md

```



Historical RTL revisions are preserved in the

\[V9 original archive](https://github.com/Snipy19/WarpMem-VX/tree/v9-original).



\## Reproduction



```bash

git clone https://github.com/Snipy19/WarpMem-VX.git

cd WarpMem-VX

```



Tools: Vivado 2025.1, XSim, SystemVerilog, UVM, Python and Tcl.



The existing project-generation script supports the legacy native-memory setup. Advanced regression scripts require a configured Vivado installation and compiled simulation snapshots.



\## Validation Scope



\- The implemented AXI4 interface supports a defined protocol subset.

\- The 100% result refers to peak functional coverage under the implemented coverage model, not RTL code coverage.

\- Timing and GLS results apply to the native memory core.

\- Historical results correspond to their respective archived RTL revisions.

\- Full formal verification, RTL code coverage closure and clean-clone build automation remain future work.



\## Author



\*\*Dhruv Raj Ghai\*\*



Electronics and Communication Engineering  

Thapar Institute of Engineering and Technology



\[LinkedIn](https://www.linkedin.com/in/dhruv-raj-ghai-0403591bb/) | \[GitHub](https://github.com/Snipy19)



