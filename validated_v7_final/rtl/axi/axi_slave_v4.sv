`timescale 1ns/1ps

module axi_slave_v4 #(
    parameter QUEUE_DEPTH = 4,
    parameter MUTATION = 0
)(
    axi_if.slave axi,

    output logic        mem_valid,
    output logic        mem_wr,
    output logic [31:0] mem_addr,
    output logic [31:0] mem_wdata,
    output logic [3:0]  mem_strb,

    input logic         mem_ready,
    input logic         mem_rvalid,
    input logic [31:0]  mem_rdata,
    input logic         mem_error,

    output logic        mem_rready
);

    localparam CMD_WIDTH = 49;

    // Internal interface to validated burst engine
    axi_if core_axi(axi.clk, axi.rst_n);

    // Write address queue
    logic [CMD_WIDTH-1:0] aw_push_data;
    logic [CMD_WIDTH-1:0] aw_pop_data;

    logic aw_full, aw_empty;
    logic aw_push, aw_pop;

    logic [$clog2(QUEUE_DEPTH+1)-1:0]
        aw_occupancy;

    // Read address queue
    logic [CMD_WIDTH-1:0] ar_push_data;
    logic [CMD_WIDTH-1:0] ar_pop_data;

    logic ar_full, ar_empty;
    logic ar_push, ar_pop;

    logic [$clog2(QUEUE_DEPTH+1)-1:0]
        ar_occupancy;

    // Pack incoming AW metadata
    assign aw_push_data = {
        axi.awid,
        axi.awaddr,
        axi.awlen,
        axi.awsize,
        axi.awburst
    };

    // Pack incoming AR metadata
    assign ar_push_data = {
        axi.arid,
        axi.araddr,
        axi.arlen,
        axi.arsize,
        axi.arburst
    };

    // Independent address acceptance
    assign axi.awready = axi.rst_n && !aw_full;
    assign axi.arready = axi.rst_n && !ar_full;

    assign aw_push = axi.awvalid && axi.awready;
    assign ar_push = axi.arvalid && axi.arready;

    // Write address FIFO
    axi_fifo #(
        .DATA_WIDTH(CMD_WIDTH),
        .DEPTH(QUEUE_DEPTH)
    ) aw_fifo (
        .clk       (axi.clk),
        .rst_n     (axi.rst_n),

        .push      (aw_push),
        .push_data (aw_push_data),

        .pop       (aw_pop),
        .pop_data  (aw_pop_data),

        .full      (aw_full),
        .empty     (aw_empty),
        .occupancy (aw_occupancy)
    );

    // Independent accepted-command accounting (simulation only)
`ifndef SYNTHESIS
    integer ar_expected = 0;
    always @(posedge axi.clk) begin
        if (!axi.rst_n) ar_expected <= 0;
        else begin
            if (ar_expected != int'(ar_occupancy))
                $error("MUTATION_CHECK FIFO_ACCOUNTING_FAIL expected=%0d actual=%0d", ar_expected, ar_occupancy);
            ar_expected <= ar_expected + int'(ar_push) - int'(ar_pop);
        end
    end
`endif

    // Read address FIFO
    axi_fifo #(
        .DATA_WIDTH(CMD_WIDTH),
        .DEPTH(QUEUE_DEPTH)
    ) ar_fifo (
        .clk       (axi.clk),
        .rst_n     (axi.rst_n),

        .push      (ar_push && (MUTATION != 8)),
        .push_data (ar_push_data),

        .pop       (ar_pop),
        .pop_data  (ar_pop_data),

        .full      (ar_full),
        .empty     (ar_empty),
        .occupancy (ar_occupancy)
    );

    // Forward oldest queued write command
    assign {
        core_axi.awid,
        core_axi.awaddr,
        core_axi.awlen,
        core_axi.awsize,
        core_axi.awburst
    } = aw_pop_data;

    assign core_axi.awvalid =
        axi.rst_n && !aw_empty;

    assign aw_pop =
        core_axi.awvalid && core_axi.awready;

    // Forward oldest queued read command
    assign {
        core_axi.arid,
        core_axi.araddr,
        core_axi.arlen,
        core_axi.arsize,
        core_axi.arburst
    } = ar_pop_data;

    assign core_axi.arvalid =
        axi.rst_n && !ar_empty;

    assign ar_pop =
        core_axi.arvalid && core_axi.arready;

    // Write data channel
    // AXI4 write data follows AW acceptance order.
    assign core_axi.wdata  = axi.wdata;
    assign core_axi.wstrb  = axi.wstrb;
    assign core_axi.wlast  = axi.wlast;
    assign core_axi.wvalid = axi.wvalid;

    assign axi.wready = core_axi.wready;

    // Write response channel
    assign axi.bid = core_axi.bid ^ ((MUTATION == 4) ? 4'h1 : 4'h0);
    assign axi.bresp = (MUTATION == 6 && core_axi.bresp != 0) ? 2'b00 : core_axi.bresp;
    assign axi.bvalid = core_axi.bvalid;

    assign core_axi.bready = axi.bready;

    // Read response channel
    assign axi.rid    = core_axi.rid;
    logic stall_flip;
    always_ff @(posedge axi.clk) begin
        if (!axi.rst_n) stall_flip <= 0;
        else if (core_axi.rvalid && !axi.rready) stall_flip <= ~stall_flip;
        else stall_flip <= 0;
    end
    assign axi.rdata = core_axi.rdata ^ ((MUTATION == 7 && stall_flip) ? 32'h1 : 32'h0);
    assign axi.rresp = (MUTATION == 6 && core_axi.rresp != 0) ? 2'b00 : core_axi.rresp;
    assign axi.rlast = core_axi.rlast ^ (MUTATION == 5);
    assign axi.rvalid = core_axi.rvalid;

    assign core_axi.rready = axi.rready;

    // Reuse validated V3 burst engine
    axi_slave burst_engine (
        .axi        (core_axi),

        .mem_valid  (mem_valid),
        .mem_wr     (mem_wr),
        .mem_addr   (mem_addr),
        .mem_wdata  (mem_wdata),
        .mem_strb   (mem_strb),

        .mem_ready  (mem_ready),
        .mem_rvalid (mem_rvalid),
        .mem_rdata  (mem_rdata),
        .mem_error  (mem_error),
        .mem_rready (mem_rready)
    );

endmodule
