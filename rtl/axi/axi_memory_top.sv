`timescale 1ns/1ps

module axi_memory_top #(
    parameter MUTATION = 0
)(
    input logic clk,
    input logic rst_n,

    axi_if.slave axi_ports [0:3]
);

    localparam NUM_MASTERS = 4;

    // Native memory request channels
    logic [3:0] valid;
    logic [3:0] wr;
    logic [3:0] ready;

    logic [3:0][31:0] addr;
    logic [3:0][31:0] wdata;
    logic [3:0][3:0]  strb;

    // Native memory response channels
    logic [3:0] rvalid;
    logic [3:0] rready;
    logic [3:0] error;

    logic [3:0][31:0] rdata;

    // Four independent AXI4 burst engines
    generate
        for (genvar p = 0; p < NUM_MASTERS; p++) begin : gen_axi

            axi_slave_v4 #(
             .QUEUE_DEPTH(4),
             .MUTATION(MUTATION)
            ) slave_engine (
                .axi        (axi_ports[p]),

                .mem_valid  (valid[p]),
                .mem_wr     (wr[p]),
                .mem_addr   (addr[p]),
                .mem_wdata  (wdata[p]),
                .mem_strb   (strb[p]),

                .mem_ready  (ready[p]),
                .mem_rvalid (rvalid[p]),
                .mem_rdata  (rdata[p]),
                .mem_error  (error[p]),
                .mem_rready (rready[p])
            );

        end
    endgenerate

    // Existing validated V2 memory subsystem
    banked_memory #(
        .MUTATION(MUTATION)
    ) memory_core (
        .clk    (clk),
        .rst_n  (rst_n),

        .valid  (valid),
        .wr     (wr),
        .addr   (addr),
        .wdata  (wdata),
        .strb   (strb),

        .ready  (ready),
        .rvalid (rvalid),
        .rready (rready),
        .rdata  (rdata),
        .error  (error)
    );

endmodule
