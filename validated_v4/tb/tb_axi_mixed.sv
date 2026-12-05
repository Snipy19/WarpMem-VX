
`timescale 1ns/1ps

module tb_axi_mixed;

    localparam NUM_MASTERS = 4;
    localparam NUM_TXN = 32;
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

    bit [3:0] initialized = 0;
    bit [3:0] mixed_done = 0;
    bit [3:0] reset_ready = 0;
    bit [3:0] recovery_done = 0;

    bit mixed_enable = 0;
    bit reset_phase = 0;
    bit recovery_enable = 0;

    int aw_count[4];
    int ar_count[4];
    int b_count[4];
    int r_count[4];

    int max_pending[4];
    int checked[4];

    int aw_stalls[4];
    int ar_stalls[4];
    int simultaneous_accepts[4];

    int max_total_pending = 0;

    // Separate read and write regions.
    // Prevents ambiguous cross-channel memory ordering.

    function automatic logic [31:0] read_addr(
        input int p,
        input int t
    );
        return p*8192 + t*16;
    endfunction

    function automatic logic [31:0] write_addr(
        input int p,
        input int t
    );
        return p*8192 + 4096 + t*16;
    endfunction

    function automatic logic [31:0] pattern(
        input int p,
        input int t,
        input int b,
        input bit region
    );
        return 32'hA0000000 |
               (32'(region) << 27) |
               (p << 24) |
               (t << 8) |
               b;
    endfunction

    function automatic logic [3:0] tid(
        input int t
    );
        return 4'(t % 8);
    endfunction

    // Global outstanding monitor

    always @(posedge clk) begin

        int pending;

        if (rst_n && mixed_enable &&
            !reset_phase) begin

            pending = 0;

            for (int i=0; i<4; i++) begin

                pending += aw_count[i]
                         - b_count[i];

                pending += ar_count[i]
                         - r_count[i];

            end

            if (pending > max_total_pending)
                max_total_pending = pending;

            if (pending > 36)
                $fatal(1,
                    "GLOBAL OUTSTANDING LIMIT EXCEEDED");

        end

    end

    generate

        for (genvar p=0; p<4; p++) begin : masters

            // Transaction accounting

            always @(posedge clk) begin

                int pending;

                if (!rst_n || !mixed_enable) begin

                    aw_count[p] <= 0;
                    ar_count[p] <= 0;
                    b_count[p] <= 0;
                    r_count[p] <= 0;

                end else begin

                    if (bus[p].awvalid &&
                        bus[p].awready)
                        aw_count[p] <= aw_count[p]+1;

                    if (bus[p].arvalid &&
                        bus[p].arready)
                        ar_count[p] <= ar_count[p]+1;

                    if (bus[p].bvalid &&
                        bus[p].bready)
                        b_count[p] <= b_count[p]+1;

                    if (bus[p].rvalid &&
                        bus[p].rready &&
                        bus[p].rlast)
                        r_count[p] <= r_count[p]+1;

                    if (!reset_phase) begin

                        pending =
                            aw_count[p] - b_count[p] +
                            ar_count[p] - r_count[p];

                        if (pending > max_pending[p])
                            max_pending[p] <= pending;

                        if (pending > 9)
                            $fatal(1,
                                "PORT OUTSTANDING LIMIT");

                        if (bus[p].awvalid &&
                            !bus[p].awready)
                            aw_stalls[p] <=
                                aw_stalls[p]+1;

                        if (bus[p].arvalid &&
                            !bus[p].arready)
                            ar_stalls[p] <=
                                ar_stalls[p]+1;

                        if (bus[p].awvalid &&
                            bus[p].awready &&
                            bus[p].arvalid &&
                            bus[p].arready)
                            simultaneous_accepts[p] <=
                                simultaneous_accepts[p]+1;

                    end

                end

            end

            // Initialize all master signals

            task automatic idle_bus();

                bus[p].awvalid = 0;
                bus[p].awaddr = 0;
                bus[p].awid = 0;
                bus[p].awlen = 0;
                bus[p].awsize = 2;
                bus[p].awburst = 1;

                bus[p].wvalid = 0;
                bus[p].wdata = 0;
                bus[p].wstrb = 0;
                bus[p].wlast = 0;

                bus[p].bready = 0;

                bus[p].arvalid = 0;
                bus[p].araddr = 0;
                bus[p].arid = 0;
                bus[p].arlen = 0;
                bus[p].arsize = 2;
                bus[p].arburst = 1;

                bus[p].rready = 0;

            endtask

            // AW channel transaction

            task automatic send_aw(
                input logic [31:0] address,
                input logic [3:0] id
            );

                @(negedge clk);

                bus[p].awaddr = address;
                bus[p].awid = id;
                bus[p].awlen = BURST_LEN-1;
                bus[p].awsize = 2;
                bus[p].awburst = 1;
                bus[p].awvalid = 1;

                do @(posedge clk);
                while (!bus[p].awready);

                @(negedge clk);
                bus[p].awvalid = 0;

            endtask

            // AR channel transaction

            task automatic send_ar(
                input logic [31:0] address,
                input logic [3:0] id
            );

                @(negedge clk);

                bus[p].araddr = address;
                bus[p].arid = id;
                bus[p].arlen = BURST_LEN-1;
                bus[p].arsize = 2;
                bus[p].arburst = 1;
                bus[p].arvalid = 1;

                do @(posedge clk);
                while (!bus[p].arready);

                @(negedge clk);
                bus[p].arvalid = 0;

            endtask

            // W channel burst

            task automatic send_w(
                input int t,
                input bit region
            );

                for (int b=0; b<BURST_LEN; b++) begin

                    repeat ($urandom_range(3,0))
                        @(negedge clk);

                    @(negedge clk);

                    bus[p].wdata =
                        pattern(p,t,b,region);

                    bus[p].wstrb = 4'hF;

                    bus[p].wlast =
                        (b == BURST_LEN-1);

                    bus[p].wvalid = 1;

                    do @(posedge clk);
                    while (!bus[p].wready);

                    @(negedge clk);
                    bus[p].wvalid = 0;

                end

            endtask

            // B response checker

            task automatic check_b(
                input logic [3:0] id
            );

                repeat ($urandom_range(8,0))
                    @(negedge clk);

                @(negedge clk);
                bus[p].bready = 1;

                do @(posedge clk);
                while (!bus[p].bvalid);

                if (bus[p].bid !== id ||
                    bus[p].bresp !== 2'b00)
                    $fatal(1,
                        "B RESPONSE FAILURE port=%0d",
                        p);

                checked[p]++;

                @(negedge clk);
                bus[p].bready = 0;

            endtask

            // R response checker

            task automatic check_r(
                input int t,
                input bit region,
                input logic [3:0] id
            );

                for (int b=0; b<BURST_LEN; b++) begin

                    repeat ($urandom_range(8,0))
                        @(negedge clk);

                    @(negedge clk);
                    bus[p].rready = 1;

                    do @(posedge clk);
                    while (!bus[p].rvalid);

                    if (bus[p].rid !== id)
                        $fatal(1,"RID FAILURE");

                    if (bus[p].rresp !== 2'b00)
                        $fatal(1,"RRESP FAILURE");

                    if (bus[p].rlast !==
                        (b == BURST_LEN-1))
                        $fatal(1,"RLAST FAILURE");

                    if (bus[p].rdata !==
                        pattern(p,t,b,region))
                        $fatal(1,
                            "DATA FAILURE port=%0d txn=%0d beat=%0d expected=%h actual=%h",
                            p,t,b,
                            pattern(p,t,b,region),
                            bus[p].rdata);

                    checked[p]++;

                    @(negedge clk);
                    bus[p].rready = 0;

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
                bus[p].awvalid && !bus[p].awready
                |=> bus[p].awvalid &&
                    $stable({
                        bus[p].awid,
                        bus[p].awaddr,
                        bus[p].awlen,
                        bus[p].awsize,
                        bus[p].awburst
                    })
            ) else $fatal(1,"AW STABILITY FAILURE");

            assert property (
                @(posedge clk)
                disable iff (!rst_n)
                bus[p].arvalid && !bus[p].arready
                |=> bus[p].arvalid &&
                    $stable({
                        bus[p].arid,
                        bus[p].araddr,
                        bus[p].arlen,
                        bus[p].arsize,
                        bus[p].arburst
                    })
            ) else $fatal(1,"AR STABILITY FAILURE");

            assert property (
                @(posedge clk)
                disable iff (!rst_n)
                bus[p].wvalid && !bus[p].wready
                |=> bus[p].wvalid &&
                    $stable({
                        bus[p].wdata,
                        bus[p].wstrb,
                        bus[p].wlast
                    })
            ) else $fatal(1,"W STABILITY FAILURE");

            initial begin

                checked[p] = 0;
                max_pending[p] = 0;
                aw_stalls[p] = 0;
                ar_stalls[p] = 0;
                simultaneous_accepts[p] = 0;

                idle_bus();

                wait (rst_n == 1);

                // PHASE 1:
                // Initialize read region.

                for (int t=0; t<NUM_TXN; t++) begin

                    send_aw(read_addr(p,t),tid(t));
                    send_w(t,0);
                    check_b(tid(t));

                end

                initialized[p] = 1;

                wait (mixed_enable == 1);

                // PHASE 2:
                // All five channels operate concurrently.

                fork

                    begin
                        for (int t=0;t<NUM_TXN;t++)
                            send_aw(
                                write_addr(p,t),
                                tid(t)
                            );
                    end

                    begin
                        for (int t=0;t<NUM_TXN;t++)
                            send_ar(
                                read_addr(p,t),
                                tid(t)
                            );
                    end

                    begin

                        // Delay W traffic to saturate
                        // both address queues.

                        repeat (100)
                            @(negedge clk);

                        for (int t=0;t<NUM_TXN;t++)
                            send_w(t,1);

                    end

                    begin

                        repeat (100)
                            @(negedge clk);

                        for (int t=0;t<NUM_TXN;t++)
                            check_b(tid(t));

                    end

                    begin

                        repeat (100)
                            @(negedge clk);

                        for (int t=0;t<NUM_TXN;t++)
                            check_r(t,0,tid(t));

                    end

                join

                repeat (5) @(negedge clk);

                if (aw_count[p] != NUM_TXN ||
                    ar_count[p] != NUM_TXN ||
                    b_count[p] != NUM_TXN ||
                    r_count[p] != NUM_TXN)
                    $fatal(1,
                        "MIXED COMPLETION FAILURE");

                if (max_pending[p] != 9)
                    $fatal(1,
                        "SATURATION FAILURE port=%0d max=%0d",
                        p,max_pending[p]);

                if (simultaneous_accepts[p] == 0 ||
                    aw_stalls[p] == 0 ||
                    ar_stalls[p] == 0)
                    $fatal(1,
                        "MIXED COVERAGE FAILURE");

                $display(
                    "MIXED_PORT_PASS port=%0d MAX_PENDING=%0d SIMULTANEOUS_ACCEPTS=%0d AW_STALLS=%0d AR_STALLS=%0d",
                    p,max_pending[p],
                    simultaneous_accepts[p],
                    aw_stalls[p],ar_stalls[p]
                );

                mixed_done[p] = 1;

                wait (mixed_enable == 0);

                // PHASE 3:
                // Read back mixed-traffic writes.

                for (int t=0;t<NUM_TXN;t++) begin

                    send_ar(write_addr(p,t),tid(t));
                    check_r(t,1,tid(t));

                end

                // PHASE 4:
                // Queue requests without completing them.

                fork

                    begin
                        for (int t=0;t<4;t++)
                            send_aw(
                                write_addr(p,t),
                                tid(t)
                            );
                    end

                    begin
                        for (int t=0;t<4;t++)
                            send_ar(
                                read_addr(p,t),
                                tid(t)
                            );
                    end

                join

                reset_ready[p] = 1;

                wait (rst_n == 0);

                idle_bus();

                wait (recovery_enable == 1);

                // PHASE 5:
                // Check for stale responses.

                repeat (20) begin

                    @(posedge clk);

                    if (bus[p].bvalid ||
                        bus[p].rvalid)
                        $fatal(1,
                            "STALE RESPONSE AFTER RESET");

                end

                // Fresh write and read after reset.

                send_aw(write_addr(p,0),4'hF);
                send_w(0,1);
                check_b(4'hF);

                send_ar(write_addr(p,0),4'hE);
                check_r(0,1,4'hE);

                $display(
                    "RESET_RECOVERY_PASS port=%0d",
                    p
                );

                recovery_done[p] = 1;

            end

        end

    endgenerate

    initial begin

        repeat (5) @(negedge clk);
        rst_n = 1;

        wait (&initialized);

        @(negedge clk);
        mixed_enable = 1;

        wait (&mixed_done);

        @(negedge clk);

        if (max_total_pending != 36)
            $fatal(1,
                "GLOBAL SATURATION FAILURE max=%0d",
                max_total_pending);

        mixed_enable = 0;

        $display(
            "MIXED_SATURATION_PASS MAX_TOTAL_PENDING=%0d",
            max_total_pending
        );

        wait (&reset_ready);

        @(negedge clk);
        reset_phase = 1;

        repeat (10) @(negedge clk);

        rst_n = 0;

        repeat (5) @(negedge clk);

        rst_n = 1;

        repeat (2) @(negedge clk);

        recovery_enable = 1;

        wait (&recovery_done);

        $display("--------------------------------");
        $display("AXI_MIXED_PASS");
        $display("PORTS_PASSED=4/4");
        $display("MAX_TOTAL_PENDING=%0d",
                 max_total_pending);
        $display("MIXED_WRITE_BURSTS=%0d",
                 NUM_MASTERS*NUM_TXN);
        $display("MIXED_READ_BURSTS=%0d",
                 NUM_MASTERS*NUM_TXN);
        $display("RESET_RECOVERY=4/4");
        $display("TOTAL_CHECKED=%0d",
                 checked[0]+checked[1]+
                 checked[2]+checked[3]);
        $display("--------------------------------");

        $finish;

    end

    initial begin
        #10000000;
        $fatal(1,"MIXED TEST TIMEOUT");
    end

endmodule
