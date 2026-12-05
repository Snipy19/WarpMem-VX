
`timescale 1ns/1ps

package axi_uvm_pkg;

    import uvm_pkg::*;

    `include "uvm_macros.svh"

    // Transaction and configuration

    `include "axi_transaction.svh"
    `include "axi_config.svh"

    // AXI agent components

    `include "agents/axi_sequencer.svh"
    `include "agents/axi_driver.svh"
    `include "agents/axi_monitor.svh"
    `include "agents/axi_agent.svh"

    // Verification environment

    `include "env/axi_scoreboard.svh"
    `include "env/axi_coverage.svh"
    `include "env/axi_virtual_sequencer.svh"
    `include "env/axi_env.svh"

    // Stimulus generation

    `include "sequences/axi_base_seq.svh"
    `include "sequences/axi_init_seq.svh"
    `include "sequences/axi_random_seq.svh"
    `include "sequences/axi_stress_seq.svh"
    `include "sequences/axi_error_seq.svh"
    `include "sequences/axi_virtual_seq.svh"

    // Test library

    `include "tests/axi_base_test.svh"

endpackage
