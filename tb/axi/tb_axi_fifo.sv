
`timescale 1ns/1ps

module tb_axi_fifo;

    localparam WIDTH = 49;
    localparam DEPTH = 4;

    logic clk = 0;
    logic rst_n = 0;

    always #5 clk = ~clk;

    logic push = 0;
    logic pop = 0;

    logic [WIDTH-1:0] push_data = 0;
    logic [WIDTH-1:0] pop_data;

    logic full, empty;
    logic [$clog2(DEPTH+1)-1:0] occupancy;

    axi_fifo #(
        .DATA_WIDTH(WIDTH),
        .DEPTH(DEPTH)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .push(push),
        .push_data(push_data),
        .pop(pop),
        .pop_data(pop_data),
        .full(full),
        .empty(empty),
        .occupancy(occupancy)
    );

    // Independent reference model
    logic [WIDTH-1:0] model[$];

    int cycles_checked = 0;
    int writes_checked = 0;
    int reads_checked = 0;

    int overflow_attempts = 0;
    int underflow_attempts = 0;
    int simultaneous_ops = 0;
    int full_replace_ops = 0;
    int reset_checks = 0;

    int unsigned seed = 42;

    bit coverage_matrix[0:DEPTH][0:3];

    // Check FIFO status and head data
    task automatic check_state();

        if (occupancy !== model.size())
            $fatal(1,
                "OCCUPANCY mismatch actual=%0d expected=%0d",
                occupancy, model.size());

        if (full !== (model.size() == DEPTH))
            $fatal(1,"FULL flag mismatch");

        if (empty !== (model.size() == 0))
            $fatal(1,"EMPTY flag mismatch");

        if (model.size() > 0) begin
            if (pop_data !== model[0])
                $fatal(1,
                    "DATA mismatch actual=%h expected=%h",
                    pop_data, model[0]);
        end else begin
            if (pop_data !== '0)
                $fatal(1,"Empty FIFO output mismatch");
        end

    endtask

    // Drive and independently predict one cycle
    task automatic step(
        input bit req_push,
        input bit req_pop,
        input logic [WIDTH-1:0] data
    );

        bit accepted_push;
        bit accepted_pop;

        logic [WIDTH-1:0] expected;

        @(negedge clk);

        push = req_push;
        pop = req_pop;
        push_data = data;

        @(posedge clk);

        check_state();

        coverage_matrix[model.size()]
                       [{req_push,req_pop}] = 1;

        accepted_pop =
            req_pop && (model.size() > 0);

        accepted_push =
            req_push &&
            ((model.size() < DEPTH) || accepted_pop);

        if (req_push && !accepted_push)
            overflow_attempts++;

        if (req_pop && !accepted_pop)
            underflow_attempts++;

        if (accepted_push && accepted_pop) begin

            simultaneous_ops++;

            if (model.size() == DEPTH)
                full_replace_ops++;

        end

        if (accepted_pop) begin

            expected = model.pop_front();

            if (pop_data !== expected)
                $fatal(1,"FIFO ordering failure");

            reads_checked++;

        end

        if (accepted_push) begin

            model.push_back(data);
            writes_checked++;

        end

        #1;

        check_state();

        cycles_checked++;

    endtask

    // Reset including non-empty FIFO
    task automatic reset_fifo();

        @(negedge clk);

        rst_n = 0;
        push = 0;
        pop = 0;

        model.delete();

        repeat (2) @(posedge clk);

        #1;
        check_state();

        @(negedge clk);
        rst_n = 1;

        reset_checks++;

    endtask

    // Assertions

    assert property (
        @(posedge clk)
        disable iff (!rst_n)
        occupancy <= DEPTH
    ) else $fatal(1,"FIFO occupancy exceeded depth");

    assert property (
        @(posedge clk)
        disable iff (!rst_n)
        full |-> !empty
    ) else $fatal(1,"FIFO flag inconsistency");

    assert property (
        @(posedge clk)
        disable iff (!rst_n)
        empty && pop && !push
        |=> empty
    ) else $fatal(1,"FIFO underflow");

    assert property (
        @(posedge clk)
        disable iff (!rst_n)
        full && push && !pop
        |=> full
    ) else $fatal(1,"FIFO overflow");

    assert property (
        @(posedge clk)
        disable iff (!rst_n)
        !empty && !pop
        |=> $stable(pop_data)
    ) else $fatal(1,"FIFO head stability failure");

    initial begin

        int covered;
        logic [WIDTH-1:0] random_data;

        if ($value$plusargs("SEED=%d",seed))
            $display("SEED=%0d",seed);

        random_data = $urandom(seed);

        reset_fifo();

        // TEST 1: Empty FIFO underflow
        repeat (8)
            step(0,1,0);

        // TEST 2: Fill FIFO
        for (int i=0; i<DEPTH; i++)
            step(1,0,49'(i+100));

        // TEST 3: Overflow protection
        repeat (8)
            step(1,0,49'h123456789);

        // TEST 4: Full simultaneous push/pop
        for (int i=0; i<32; i++)
            step(1,1,49'(i+1000));

        // TEST 5: Drain and verify ordering
        repeat (DEPTH)
            step(0,1,0);

        // TEST 6: Empty simultaneous push/pop
        step(1,1,49'hABCDE);
        step(0,1,0);

        // TEST 7: Exhaustive occupancy x operation
        for (int level=0; level<=DEPTH; level++) begin

            for (int op=0; op<4; op++) begin

                reset_fifo();

                for (int j=0; j<level; j++)
                    step(1,0,49'(j+500));

                step(
                    op[1],
                    op[0],
                    49'hABCDEF123
                );

            end

        end

        // TEST 8: Reset with pending entries
        reset_fifo();

        repeat (3)
            step(1,0,49'hDEADBEEF);

        reset_fifo();

        // TEST 9: Randomized stress testing
        repeat (20000) begin

            random_data = {
                17'($urandom),
                32'($urandom)
            };

            step(
                1'($urandom),
                1'($urandom),
                random_data
            );

        end

        // Drain remaining entries
        while (model.size() > 0)
            step(0,1,0);

        covered = 0;

        for (int i=0; i<=DEPTH; i++)
            for (int j=0; j<4; j++)
                if (coverage_matrix[i][j])
                    covered++;

        if (covered != (DEPTH+1)*4)
            $fatal(1,"FIFO coverage incomplete");

        if (full_replace_ops == 0 ||
            overflow_attempts == 0 ||
            underflow_attempts == 0)
            $fatal(1,"Required corner cases missing");

        $display("--------------------------------");
        $display("AXI_FIFO_PASS");
        $display("CYCLES_CHECKED=%0d",cycles_checked);
        $display("WRITES_CHECKED=%0d",writes_checked);
        $display("READS_CHECKED=%0d",reads_checked);
        $display("OVERFLOW_ATTEMPTS=%0d",overflow_attempts);
        $display("UNDERFLOW_ATTEMPTS=%0d",underflow_attempts);
        $display("SIMULTANEOUS_OPS=%0d",simultaneous_ops);
        $display("FULL_REPLACE_OPS=%0d",full_replace_ops);
        $display("RESET_CHECKS=%0d",reset_checks);
        $display("COVERAGE_BINS=%0d/%0d",
                 covered,(DEPTH+1)*4);
        $display("FUNCTIONAL_COVERAGE=%0.2f%%",
                 100.0*covered/((DEPTH+1)*4));
        $display("--------------------------------");

        $finish;

    end

    initial begin
        #1000000;
        $fatal(1,"FIFO TEST TIMEOUT");
    end

endmodule
