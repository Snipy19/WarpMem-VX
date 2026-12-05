
`timescale 1ns/1ps

module tb_axi_uvm #(
    parameter MUTATION = 0
);

    import uvm_pkg::*;
    import axi_uvm_pkg::*;

    `include "uvm_macros.svh"

    // Clock and reset

    logic clk = 0;
    logic rst_n = 0;

    always #5 clk = ~clk;

    // Four independent AXI interfaces

    axi_if bus[0:3](clk,rst_n);

    // Validated V4 DUT

    axi_memory_top #(
        .MUTATION(MUTATION)
    ) dut (

        .clk(clk),
        .rst_n(rst_n),
        .axi_ports(bus)

    );

    // Protocol assertion instances

    generate

        for (genvar p=0;p<4;p++) begin: gen_sva

            axi_assertions #(
                .PORT_ID(p)
            ) protocol_checker (
                .axi(bus[p])
            );

        end

    endgenerate

    // Initial reset

    initial begin

        rst_n = 0;

        repeat (10)
            @(negedge clk);

        rst_n = 1;

        $display(
            "RESET_RELEASED TIME=%0t",
            $time
        );

    end

    // UVM configuration and test execution

    initial begin

        string test_name;

        $timeformat(-9,2," ns",12);

        uvm_config_db #(virtual axi_if)::set(
            null,
            "uvm_test_top",
            "vif_0",
            bus[0]
        );

        uvm_config_db #(virtual axi_if)::set(
            null,
            "uvm_test_top",
            "vif_1",
            bus[1]
        );

        uvm_config_db #(virtual axi_if)::set(
            null,
            "uvm_test_top",
            "vif_2",
            bus[2]
        );

        uvm_config_db #(virtual axi_if)::set(
            null,
            "uvm_test_top",
            "vif_3",
            bus[3]
        );

        if (!$value$plusargs(
            "UVM_TESTNAME=%s",
            test_name
        ))

            test_name = "axi_smoke_test";

        $display(
            "===================================="
        );

        $display(
            "GPU MEMORY UVM VERIFICATION V5"
        );

        $display(
            "TEST=%s MUTATION=%0d",
            test_name,
            MUTATION
        );

        $display(
            "===================================="
        );

        run_test(test_name);

    end

    // Global simulation watchdog: 100 ms

    initial begin

        #100000000;

        `uvm_fatal(
            "GLOBAL_TIMEOUT",
            "Simulation watchdog expired"
        )

    end

endmodule
