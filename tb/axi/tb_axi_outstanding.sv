
`timescale 1ns/1ps

module tb_axi_outstanding;

    localparam NUM_MASTERS = 4;
    localparam NUM_TXN = 64;
    localparam BURST_LEN = 4;

    logic clk = 0;
    logic rst_n = 0;

    always #5 clk = ~clk;

    axi_if bus[0:3](clk, rst_n);

    axi_memory_top dut (
        .clk(clk),
        .rst_n(rst_n),
        .axi_ports(bus)
    );

    bit [3:0] done = 0;

    int aw_count[4];
    int ar_count[4];
    int b_count[4];
    int r_count[4];
    int w_count[4];

    int max_aw_pending[4];
    int max_ar_pending[4];

    int aw_stalls[4];
    int ar_stalls[4];

    int max_total_pending = 0;

    int checked[4];

    function automatic logic [31:0] txn_addr(
        input int port,
        input int txn
    );
        return port * 8192 + txn * 16;
    endfunction

    function automatic logic [3:0] txn_id(
        input int txn
    );
        return 4'(txn % 8);
    endfunction

    function automatic logic [31:0] txn_data(
        input int port,
        input int txn,
        input int beat
    );
        return 32'hA0000000 |
               (port << 24) |
               (txn << 8) |
               beat;
    endfunction

    // Track aggregate outstanding transactions
    always @(posedge clk) begin

        int pending;

        if (!rst_n) begin
            max_total_pending = 0;
        end else begin

            pending = 0;

            for (int i=0; i<4; i++) begin

                pending +=
                    aw_count[i] - b_count[i];

                pending +=
                    ar_count[i] - r_count[i];

            end

            if (pending > max_total_pending)
                max_total_pending = pending;

        end

    end

    generate

        for (genvar p=0; p<4; p++) begin : masters

            // Outstanding transaction monitor
            always @(posedge clk) begin

                int aw_pending;
                int ar_pending;

                if (!rst_n) begin

                    aw_count[p] <= 0;
                    ar_count[p] <= 0;
                    b_count[p] <= 0;
                    r_count[p] <= 0;
                    w_count[p] <= 0;

                    max_aw_pending[p] <= 0;
                    max_ar_pending[p] <= 0;

                    aw_stalls[p] <= 0;
                    ar_stalls[p] <= 0;

                end else begin

                    if (bus[p].awvalid &&
                        bus[p].awready)
                        aw_count[p] <= aw_count[p]+1;

                    if (bus[p].arvalid &&
                        bus[p].arready)
                        ar_count[p] <= ar_count[p]+1;

                    if (bus[p].wvalid &&
                        bus[p].wready)
                        w_count[p] <= w_count[p]+1;

                    if (bus[p].bvalid &&
                        bus[p].bready)
                        b_count[p] <= b_count[p]+1;

                    if (bus[p].rvalid &&
                        bus[p].rready &&
                        bus[p].rlast)
                        r_count[p] <= r_count[p]+1;

                    if (bus[p].awvalid &&
                        !bus[p].awready)
                        aw_stalls[p] <= aw_stalls[p]+1;

                    if (bus[p].arvalid &&
                        !bus[p].arready)
                        ar_stalls[p] <= ar_stalls[p]+1;

                    aw_pending =
                        aw_count[p] - b_count[p];

                    ar_pending =
                        ar_count[p] - r_count[p];

                    if (aw_pending >
                        max_aw_pending[p])
                        max_aw_pending[p] <= aw_pending;

                    if (ar_pending >
                        max_ar_pending[p])
                        max_ar_pending[p] <= ar_pending;

                end

            end

            // Independent AW producer
            task automatic send_aw();

                for (int t=0; t<NUM_TXN; t++) begin

                    @(negedge clk);

                    bus[p].awid = txn_id(t);
                    bus[p].awaddr = txn_addr(p,t);
                    bus[p].awlen = BURST_LEN-1;
                    bus[p].awsize = 3'd2;
                    bus[p].awburst = 2'b01;
                    bus[p].awvalid = 1;

                    do @(posedge clk);
                    while (!bus[p].awready);

                    @(negedge clk);
                    bus[p].awvalid = 0;

                end

            endtask

            // Independent W producer
            task automatic send_w();

                repeat (30) @(negedge clk);

                for (int t=0; t<NUM_TXN; t++) begin

                    for (int b=0; b<BURST_LEN; b++) begin

                        repeat ($urandom_range(3,0))
                            @(negedge clk);

                        @(negedge clk);

                        bus[p].wdata =
                            txn_data(p,t,b);

                        bus[p].wstrb = 4'hF;

                        bus[p].wlast =
                            (b == BURST_LEN-1);

                        bus[p].wvalid = 1;

                        do @(posedge clk);
                        while (!bus[p].wready);

                        @(negedge clk);
                        bus[p].wvalid = 0;

                    end

                end

            endtask

            // Independent B response checker
            task automatic check_b();

                repeat (60) @(negedge clk);

                for (int t=0; t<NUM_TXN; t++) begin

                    repeat ($urandom_range(12,2))
                        @(negedge clk);

                    @(negedge clk);
                    bus[p].bready = 1;

                    do @(posedge clk);
                    while (!bus[p].bvalid);

                    if (bus[p].bid !== txn_id(t))
                        $fatal(1,
                            "B ID ORDER FAILURE port=%0d txn=%0d",
                            p,t);

                    if (bus[p].bresp !== 2'b00)
                        $fatal(1,
                            "BRESP FAILURE port=%0d txn=%0d",
                            p,t);

                    checked[p]++;

                    @(negedge clk);
                    bus[p].bready = 0;

                end

            endtask

            // Independent AR producer
            task automatic send_ar();

                for (int t=0; t<NUM_TXN; t++) begin

                    @(negedge clk);

                    bus[p].arid = txn_id(t);
                    bus[p].araddr = txn_addr(p,t);
                    bus[p].arlen = BURST_LEN-1;
                    bus[p].arsize = 3'd2;
                    bus[p].arburst = 2'b01;
                    bus[p].arvalid = 1;

                    do @(posedge clk);
                    while (!bus[p].arready);

                    @(negedge clk);
                    bus[p].arvalid = 0;

                end

            endtask

            // Independent R response scoreboard
            task automatic check_r();

                repeat (60) @(negedge clk);

                for (int t=0; t<NUM_TXN; t++) begin

                    for (int b=0; b<BURST_LEN; b++) begin

                        repeat ($urandom_range(10,0))
                            @(negedge clk);

                        @(negedge clk);
                        bus[p].rready = 1;

                        do @(posedge clk);
                        while (!bus[p].rvalid);

                        if (bus[p].rid !== txn_id(t))
                            $fatal(1,
                                "R ID ORDER FAILURE port=%0d txn=%0d",
                                p,t);

                        if (bus[p].rresp !== 2'b00)
                            $fatal(1,"RRESP FAILURE");

                        if (bus[p].rlast !==
                            (b == BURST_LEN-1))
                            $fatal(1,"RLAST FAILURE");

                        if (bus[p].rdata !==
                            txn_data(p,t,b))
                            $fatal(1,
                                "DATA FAILURE port=%0d txn=%0d beat=%0d expected=%h actual=%h",
                                p,t,b,
                                txn_data(p,t,b),
                                bus[p].rdata);

                        checked[p]++;

                        @(negedge clk);
                        bus[p].rready = 0;

                    end

                end

            endtask

            // Protocol assertions

            assert property (
                @(posedge clk)
                disable iff (!rst_n)
                bus[p].bvalid && !bus[p].bready
                |=> bus[p].bvalid &&
                    $stable({
                        bus[p].bid,
                        bus[p].bresp
                    })
            ) else $fatal(1,"B STABILITY FAILURE");

            assert property (
                @(posedge clk)
                disable iff (!rst_n)
                bus[p].rvalid && !bus[p].rready
                |=> bus[p].rvalid &&
                    $stable({
                        bus[p].rid,
                        bus[p].rdata,
                        bus[p].rresp,
                        bus[p].rlast
                    })
            ) else $fatal(1,"R STABILITY FAILURE");

            assert property (
                @(posedge clk)
                disable iff (!rst_n)
                b_count[p] <= aw_count[p]
            ) else $fatal(1,"UNEXPECTED B RESPONSE");

            assert property (
                @(posedge clk)
                disable iff (!rst_n)
                r_count[p] <= ar_count[p]
            ) else $fatal(1,"UNEXPECTED R RESPONSE");

            // Per-master stimulus
            initial begin

                checked[p] = 0;

                bus[p].awvalid = 0;
                bus[p].awid = 0;
                bus[p].awaddr = 0;
                bus[p].awlen = 0;
                bus[p].awsize = 2;
                bus[p].awburst = 1;

                bus[p].wvalid = 0;
                bus[p].wdata = 0;
                bus[p].wstrb = 0;
                bus[p].wlast = 0;

                bus[p].bready = 0;

                bus[p].arvalid = 0;
                bus[p].arid = 0;
                bus[p].araddr = 0;
                bus[p].arlen = 0;
                bus[p].arsize = 2;
                bus[p].arburst = 1;

                bus[p].rready = 0;

                wait (rst_n == 1);

                // Phase 1:
                // Multiple outstanding write bursts

                fork
                    send_aw();
                    send_w();
                    check_b();
                join

                repeat (10) @(negedge clk);

                // Phase 2:
                // Multiple outstanding read bursts

                fork
                    send_ar();
                    check_r();
                join

                repeat (10) @(negedge clk);

                // Verify transaction completion

                if (aw_count[p] != NUM_TXN ||
                    b_count[p] != NUM_TXN ||
                    ar_count[p] != NUM_TXN ||
                    r_count[p] != NUM_TXN ||
                    w_count[p] != NUM_TXN*BURST_LEN)
                    $fatal(1,
                        "TRANSACTION COUNT FAILURE port=%0d",
                        p);

                if (max_aw_pending[p] != 5)
                    $fatal(1,
                        "AW SATURATION NOT REACHED port=%0d max=%0d",
                        p,max_aw_pending[p]);

                if (max_ar_pending[p] != 5)
                    $fatal(1,
                        "AR SATURATION NOT REACHED port=%0d max=%0d",
                        p,max_ar_pending[p]);

                if (aw_stalls[p] == 0 ||
                    ar_stalls[p] == 0)
                    $fatal(1,
                        "QUEUE BACKPRESSURE NOT OBSERVED");

                $display(
                    "PORT_PASS port=%0d checked=%0d AW_MAX=%0d AR_MAX=%0d AW_STALLS=%0d AR_STALLS=%0d",
                    p,
                    checked[p],
                    max_aw_pending[p],
                    max_ar_pending[p],
                    aw_stalls[p],
                    ar_stalls[p]
                );

                done[p] = 1;

            end

        end

    endgenerate

    initial begin

        repeat (5) @(negedge clk);
        rst_n = 1;

        wait (&done);

        $display("--------------------------------");
        $display("AXI_OUTSTANDING_PASS");
        $display("PORTS_PASSED=4/4");

        $display("WRITE_BURSTS=%0d",
                 b_count[0]+b_count[1]+
                 b_count[2]+b_count[3]);

        $display("READ_BURSTS=%0d",
                 r_count[0]+r_count[1]+
                 r_count[2]+r_count[3]);

        $display("TOTAL_CHECKED=%0d",
                 checked[0]+checked[1]+
                 checked[2]+checked[3]);

        $display("MAX_TOTAL_PENDING=%0d",
                 max_total_pending);

        $display("--------------------------------");

        $finish;

    end

    initial begin
        #10000000;
        $fatal(1,"OUTSTANDING TEST TIMEOUT");
    end

endmodule
