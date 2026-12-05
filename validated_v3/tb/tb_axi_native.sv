
`timescale 1ns/1ps

module tb_axi_native;

    logic clk = 0;
    logic rst_n = 0;

    always #5 clk = ~clk;

    axi_if bus[0:3](clk, rst_n);

    axi_memory_top dut (
        .clk(clk),
        .rst_n(rst_n),
        .axi_ports(bus)
    );

    int checked[4];
    bit [3:0] done = 0;

    // Independent stimulus for each AXI master
    for (genvar p = 0; p < 4; p++) begin : masters

        logic [31:0] model[0:8191];

        task automatic write_burst(
            input logic [31:0] address,
            input int beats,
            input logic [3:0] id,
            input logic [3:0] mask,
            input logic [31:0] pattern,
            input logic [1:0] expected_resp
        );

            @(negedge clk);

            bus[p].awaddr  = address;
            bus[p].awid    = id;
            bus[p].awlen   = beats - 1;
            bus[p].awsize  = 3'd2;
            bus[p].awburst = 2'b01;
            bus[p].awvalid = 1;

            do @(posedge clk);
            while (!bus[p].awready);

            @(negedge clk);
            bus[p].awvalid = 0;

            for (int i = 0; i < beats; i++) begin

                repeat ($urandom_range(0,3))
                    @(negedge clk);

                bus[p].wdata  = pattern + i;
                bus[p].wstrb  = mask;
                bus[p].wlast  = (i == beats-1);
                bus[p].wvalid = 1;

                do @(posedge clk);
                while (!bus[p].wready);

                if (expected_resp == 0) begin
                    for (int j = 0; j < 4; j++)
                        if (mask[j])
                            model[(address >> 2)+i][8*j+:8]
                                = bus[p].wdata[8*j+:8];
                end

                @(negedge clk);
                bus[p].wvalid = 0;

            end

            // Exercise write-response backpressure
            repeat ($urandom_range(2,8))
                @(negedge clk);

            bus[p].bready = 1;

            do @(posedge clk);
            while (!bus[p].bvalid);

            if (bus[p].bid !== id ||
                bus[p].bresp !== expected_resp)
                $fatal(1,
                    "WRITE ERROR port=%0d id=%h resp=%b expected=%b",
                    p, bus[p].bid,
                    bus[p].bresp, expected_resp);

            checked[p]++;

            @(negedge clk);
            bus[p].bready = 0;

        endtask


        task automatic read_burst(
            input logic [31:0] address,
            input int beats,
            input logic [3:0] id,
            input logic [1:0] expected_resp
        );

            logic [31:0] expected_data;

            @(negedge clk);

            bus[p].araddr  = address;
            bus[p].arid    = id;
            bus[p].arlen   = beats - 1;
            bus[p].arsize  = 3'd2;
            bus[p].arburst = 2'b01;
            bus[p].arvalid = 1;

            do @(posedge clk);
            while (!bus[p].arready);

            @(negedge clk);
            bus[p].arvalid = 0;

            for (int i = 0; i < beats; i++) begin

                // Randomized read backpressure
                repeat ($urandom_range(0,8))
                    @(negedge clk);

                bus[p].rready = 1;

                do @(posedge clk);
                while (!bus[p].rvalid);

                expected_data = (expected_resp == 0)
                    ? model[(address >> 2)+i]
                    : 32'b0;

                if (bus[p].rid !== id ||
                    bus[p].rresp !== expected_resp ||
                    bus[p].rlast !== (i == beats-1) ||
                    bus[p].rdata !== expected_data)

                    $fatal(1,
                        "READ ERROR port=%0d addr=%h beat=%0d expected=%h actual=%h resp=%b",
                        p, address, i, expected_data,
                        bus[p].rdata, bus[p].rresp);

                checked[p]++;

                @(negedge clk);
                bus[p].rready = 0;

            end

        endtask


        initial begin

            checked[p] = 0;

            bus[p].awvalid = 0;
            bus[p].awaddr  = 0;
            bus[p].awid    = 0;
            bus[p].awlen   = 0;
            bus[p].awsize  = 2;
            bus[p].awburst = 1;

            bus[p].wvalid = 0;
            bus[p].wdata  = 0;
            bus[p].wstrb  = 0;
            bus[p].wlast  = 0;
            bus[p].bready = 0;

            bus[p].arvalid = 0;
            bus[p].araddr  = 0;
            bus[p].arid    = 0;
            bus[p].arlen   = 0;
            bus[p].arsize  = 2;
            bus[p].arburst = 1;
            bus[p].rready  = 0;

            wait(rst_n == 1);

            // TEST 1: Single-beat transaction
            write_burst(p*8192, 1, 1, 4'hF,
                        32'hAABBCCDD, 0);

            read_burst(p*8192, 1, 1, 0);

            // TEST 2: All supported burst lengths
            for (int n = 1; n <= 16; n++) begin

                write_burst(
                    p*8192 + n*64,
                    n, 4'(n), 4'hF,
                    32'h12340000 + p*256, 0
                );

                read_burst(
                    p*8192 + n*64,
                    n, 4'(n), 0
                );

            end

            // TEST 3: All byte-strobe combinations
            for (int m = 0; m < 16; m++) begin

                write_burst(
                    p*8192 + 2048,
                    4, 3, 4'hF,
                    32'h11223344, 0
                );

                write_burst(
                    p*8192 + 2048,
                    4, 4, 4'(m),
                    32'hAABBCCDD, 0
                );

                read_burst(
                    p*8192 + 2048,
                    4, 5, 0
                );

            end

            // TEST 4: Invalid memory address
            write_burst(
                32'h00008000,
                4, 6, 4'hF,
                32'hDEADBEEF, 2'b11
            );

            read_burst(
                32'h00008000,
                4, 7, 2'b11
            );

            // TEST 5: Unaligned address
            write_burst(
                p*8192 + 1,
                1, 8, 4'hF,
                32'hFFFFFFFF, 2'b10
            );

            read_burst(
                p*8192 + 1,
                1, 9, 2'b10
            );

            // TEST 6: Illegal 4KB boundary crossing
            write_burst(
                p*8192 + 4092,
                4, 10, 4'hF,
                32'hFFFFFFFF, 2'b10
            );

            read_burst(
                p*8192 + 4092,
                4, 11, 2'b10
            );

            // TEST 7: Randomized concurrent bursts
            repeat (250) begin

                automatic int n;
                automatic int offset;
                automatic logic [3:0] id;
                automatic logic [31:0] data;

                n = $urandom_range(1,16);
                offset = $urandom_range(0,63)*64;
                id = 4'($urandom);
                data = $urandom;

                write_burst(
                    p*8192 + offset,
                    n, id, 4'hF, data, 0
                );

                read_burst(
                    p*8192 + offset,
                    n, id, 0
                );

            end

            $display(
                "PORT_PASS port=%0d checked=%0d",
                p, checked[p]
            );

            done[p] = 1;

        end

        // Read response stability under backpressure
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
        ) else $fatal(1,"R channel stability failure");

        // Write response stability under backpressure
        assert property (
            @(posedge clk)
            disable iff (!rst_n)
            bus[p].bvalid && !bus[p].bready
            |=> bus[p].bvalid &&
                $stable({
                    bus[p].bid,
                    bus[p].bresp
                })
        ) else $fatal(1,"B channel stability failure");

    end

    initial begin

        repeat (5) @(negedge clk);
        rst_n = 1;

        wait (&done);

        $display("--------------------------------");
        $display("AXI_V3_PASS");
        $display("PORTS PASSED = 4/4");
        $display("TOTAL CHECKED = %0d",
            checked[0] + checked[1] +
            checked[2] + checked[3]);
        $display("--------------------------------");

        $finish;

    end

    initial begin
        #10000000;
        $fatal(1,"AXI V3 TIMEOUT");
    end

endmodule
