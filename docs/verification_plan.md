# Verification plan
| Scenario | Checker | Status |
|---|---|---|
| Full memory initialization | response count | unrun |
| Random reads/writes | flat reference array | unrun |
| Byte strobes | readback comparison | unrun |
| Concurrent masters / bank contention | completion and readback | unrun |
| Response backpressure | stability assertion | unrun |
| Invalid address | error response | unrun |
| Mutation 1/2 | scoreboard mismatch | unrun |
| Operation/bank/port coverage | 64-bit bin map | unrun |

Reset during traffic, explicit fairness bounds, AXI4 protocol, formal and gate-level checks are not implemented. Native testbench coverage is scenario sampling, not simulator code coverage.
