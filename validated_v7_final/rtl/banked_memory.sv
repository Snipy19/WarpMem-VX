`timescale 1ns/1ps

module banked_memory #(parameter MUTATION = 0)(
    input logic clk, rst_n,
    input logic [3:0] valid, wr,
    input logic [3:0][31:0] addr, wdata,
    input logic [3:0][3:0] strb,
    output logic [3:0] ready, rvalid,
    input logic [3:0] rready,
    output logic [3:0][31:0] rdata,
    output logic [3:0] error
);

    // Per-master request registers
    logic [3:0] busy, queued;
    logic [3:0] req_wr, req_error;
    logic [31:0] req_data [4];
    logic [3:0] req_strb [4];
    logic [9:0] req_row [4];
    logic [2:0] req_bank [4];

    // Per-bank arbitration
    logic [1:0] rr [8];
    logic [3:0] request [8];
    logic [3:0] grant [8];
    logic [3:0] issued;

    // BRAM signals
    logic [7:0] en, we;
    logic [9:0] ba [8];
    logic [31:0] bd [8], br [8];
    logic [3:0] bs [8];

    // Response pipeline
    logic [3:0] pending;
    logic [3:0] pending_write;
    logic [3:0] pending_error;
    logic [2:0] pending_bank [4];

    assign ready = {4{rst_n}} & ~busy;

    // Explicit four-port round-robin arbitration
    function automatic logic [3:0] arbitrate(
        input logic [3:0] req,
        input logic [1:0] ptr
    );
        logic [3:0] g;
        begin
            g = 4'b0000;

            case (ptr)
                2'd0: begin
                    if      (req[0]) g = 4'b0001;
                    else if (req[1]) g = 4'b0010;
                    else if (req[2]) g = 4'b0100;
                    else if (req[3]) g = 4'b1000;
                end

                2'd1: begin
                    if      (req[1]) g = 4'b0010;
                    else if (req[2]) g = 4'b0100;
                    else if (req[3]) g = 4'b1000;
                    else if (req[0]) g = 4'b0001;
                end

                2'd2: begin
                    if      (req[2]) g = 4'b0100;
                    else if (req[3]) g = 4'b1000;
                    else if (req[0]) g = 4'b0001;
                    else if (req[1]) g = 4'b0010;
                end

                2'd3: begin
                    if      (req[3]) g = 4'b1000;
                    else if (req[0]) g = 4'b0001;
                    else if (req[1]) g = 4'b0010;
                    else if (req[2]) g = 4'b0100;
                end
            endcase

            arbitrate = g;
        end
    endfunction

    // Eight independent synchronous BRAM banks
    for (genvar b = 0; b < 8; b++) begin : banks

        memory_bank ram (
            .clk   (clk),
            .en    (en[b]),
            .we    (we[b]),
            .addr  (ba[b]),
            .wdata (bd[b]),
            .strb  (bs[b]),
            .rdata (br[b])
        );

        for (genvar p = 0; p < 4; p++) begin : requests
            assign request[b][p] =
                rst_n &&
                queued[p] &&
                (req_bank[p] == 3'(b));
        end

        assign grant[b] = arbitrate(
            (MUTATION == 9) ? (request[b] & 4'b0111) : request[b], rr[b]);

`ifndef SYNTHESIS
        for (genvar q = 0; q < 4; q++) begin : progress_check
            integer wait_cycles = 0;
            always @(posedge clk) begin
                if (!rst_n || !request[b][q] || grant[b][q])
                    wait_cycles <= 0;
                else begin
                    wait_cycles <= wait_cycles + 1;
                    if (wait_cycles == 3)
                        $error("MUTATION_CHECK BANK_PROGRESS_FAIL BANK=%0d PORT=%0d", b, q);
                end
            end
        end
`endif

        // One-hot data selection
        always_comb begin
            en[b] = 0;
            we[b] = 0;
            ba[b] = 0;
            bd[b] = 0;
            bs[b] = 0;

            for (int p = 0; p < 4; p++) begin
                if (grant[b][p]) begin
                    en[b] = !req_error[p];
                    we[b] = req_wr[p];
                    ba[b] = req_row[p];
                    bd[b] = req_data[p];

                    bs[b] = (MUTATION == 1)
                            ? 4'hF : req_strb[p];
                end
            end
        end

        // Round-robin pointer update
        always_ff @(posedge clk) begin
            if (!rst_n)
                rr[b] <= 0;
            else begin
                case (grant[b])
                    4'b0001: rr[b] <= 2'd1;
                    4'b0010: rr[b] <= 2'd2;
                    4'b0100: rr[b] <= 2'd3;
                    4'b1000: rr[b] <= 2'd0;
                    default: rr[b] <= rr[b];
                endcase
            end
        end
    end

    // Determine which master requests were issued
    always_comb begin
        issued = 0;

        for (int b = 0; b < 8; b++)
            issued = issued | grant[b];
    end

    // Request and response pipeline
    always_ff @(posedge clk) begin

        if (!rst_n) begin
            busy          <= 0;
            queued        <= 0;
            pending       <= 0;
            pending_write <= 0;
            pending_error <= 0;
            req_wr        <= 0;
            req_error     <= 0;
            rvalid        <= 0;
            rdata         <= 0;
            error         <= 0;

            for (int p = 0; p < 4; p++) begin
                req_data[p]     <= 0;
                req_strb[p]     <= 0;
                req_row[p]      <= 0;
                req_bank[p]     <= 0;
                pending_bank[p] <= 0;
            end

        end else begin

            for (int p = 0; p < 4; p++) begin

                // Consume completed response
                if (rvalid[p] && rready[p]) begin
                    rvalid[p] <= 0;
                    busy[p]   <= 0;
                end

                // Stage 1: Capture request
                if (valid[p] && ready[p]) begin
                    busy[p]     <= 1;
                    queued[p]   <= 1;
                    req_wr[p]   <= wr[p];
                    req_data[p] <= wdata[p];
                    req_strb[p] <= strb[p];
                    req_row[p]  <= addr[p][14:5];
                    req_bank[p] <= (MUTATION == 3) ? {1'b0, addr[p][3:2]} : addr[p][4:2];

                    req_error[p] <=
                        (addr[p] >= 32'd32768) ||
                        (addr[p][1:0] != 0);
                end

                // Stage 2: Issue bank access
                if (issued[p]) begin
                    queued[p]        <= 0;
                    pending[p]       <= 1;
                    pending_bank[p]  <= req_bank[p];
                    pending_write[p] <= req_wr[p];
                    pending_error[p] <= req_error[p];
                end

                // Stage 3: Capture BRAM response
                if (pending[p]) begin
                    pending[p] <= 0;
                    rvalid[p]  <= 1;
                    error[p]   <= pending_error[p];

                    if (pending_write[p] ||
                        pending_error[p])
                        rdata[p] <= 32'b0;
                    else
                        rdata[p] <=
                            br[pending_bank[p]] ^
                            ((MUTATION == 2)
                            ? 32'h1 : 32'h0);
                end

            end
        end
    end

endmodule
