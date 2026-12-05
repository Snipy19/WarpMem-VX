
`timescale 1ns/1ps

module axi_slave (
    axi_if.slave axi,

    output logic        mem_valid,
    output logic        mem_wr,
    output logic [31:0] mem_addr,
    output logic [31:0] mem_wdata,
    output logic [3:0]  mem_strb,

    input  logic        mem_ready,
    input  logic        mem_rvalid,
    input  logic [31:0] mem_rdata,
    input  logic        mem_error,
    output logic        mem_rready
);

    localparam OKAY   = 2'b00;
    localparam SLVERR = 2'b10;
    localparam DECERR = 2'b11;

    typedef enum logic [3:0] {
        IDLE,
        WRITE_DATA,
        WRITE_REQ,
        WRITE_WAIT,
        WRITE_RESP,
        READ_REQ,
        READ_WAIT,
        READ_RESP
    } state_t;

    state_t state;

    logic [31:0] current_addr;
    logic [7:0] beats_left;
    logic [3:0] transaction_id;

    logic [31:0] write_buffer;
    logic [3:0]  strobe_buffer;

    logic [1:0] write_status;
    logic [1:0] read_status;
    logic [1:0] burst_status;

    logic [31:0] read_buffer;
    logic prefer_read;

    // Validate supported burst configuration
    function automatic logic [1:0] validate_burst(
        input logic [31:0] address,
        input logic [7:0] length,
        input logic [2:0] size,
        input logic [1:0] burst
    );
        logic [32:0] last_byte;

        last_byte = {1'b0, address}
                  + (({25'b0, length} + 33'd1) << 2)
                  - 33'd1;

        if (size != 3'd2 ||
            burst != 2'b01 ||
            address[1:0] != 0 ||
            length > 15)
            return SLVERR;

        if (address[31:12] != last_byte[31:12])
            return SLVERR;

        if (address >= 32768 ||
            last_byte >= 32768)
            return DECERR;

        return OKAY;
    endfunction

    // Channel control
    always_comb begin

        axi.awready = 0;
        axi.arready = 0;
        axi.wready  = 0;

        axi.bvalid = 0;
        axi.bid    = transaction_id;
        axi.bresp  = write_status;

        axi.rvalid = 0;
        axi.rid    = transaction_id;
        axi.rdata  = read_buffer;
        axi.rresp  = read_status;
        axi.rlast  = (beats_left == 0);

        mem_valid  = 0;
        mem_wr     = 0;
        mem_addr   = current_addr;
        mem_wdata  = write_buffer;
        mem_strb   = strobe_buffer;
        mem_rready = 0;

        if (axi.rst_n) begin

            case (state)

                IDLE: begin
                    if (axi.awvalid && axi.arvalid) begin
                        axi.arready = prefer_read;
                        axi.awready = !prefer_read;
                    end else begin
                        axi.awready = 1;
                        axi.arready = !axi.awvalid;
                    end
                end

                WRITE_DATA: begin
                    axi.wready = 1;
                end

                WRITE_REQ: begin
                    mem_valid = 1;
                    mem_wr    = 1;
                end

                WRITE_WAIT: begin
                    mem_rready = 1;
                end

                WRITE_RESP: begin
                    axi.bvalid = 1;
                end

                READ_REQ: begin
                    mem_valid = 1;
                    mem_wr    = 0;
                end

                READ_WAIT: begin
                    mem_rready = 1;
                end

                READ_RESP: begin
                    axi.rvalid = 1;
                end

                default: begin
                end

            endcase
        end
    end

    // Transaction state machine
    always_ff @(posedge axi.clk) begin

        if (!axi.rst_n) begin

            state          <= IDLE;
            current_addr   <= 0;
            beats_left     <= 0;
            transaction_id <= 0;

            write_buffer   <= 0;
            strobe_buffer  <= 0;
            read_buffer    <= 0;

            write_status   <= OKAY;
            read_status    <= OKAY;
            burst_status   <= OKAY;

            prefer_read    <= 0;

        end else begin

            case (state)

                IDLE: begin

                    if (axi.awvalid && axi.awready) begin

                        current_addr   <= axi.awaddr;
                        beats_left     <= axi.awlen;
                        transaction_id <= axi.awid;

                        burst_status <= validate_burst(
                            axi.awaddr,
                            axi.awlen,
                            axi.awsize,
                            axi.awburst
                        );

                        write_status <= validate_burst(
                            axi.awaddr,
                            axi.awlen,
                            axi.awsize,
                            axi.awburst
                        );

                        prefer_read <= 1;
                        state <= WRITE_DATA;

                    end else if (axi.arvalid &&
                                 axi.arready) begin

                        current_addr   <= axi.araddr;
                        beats_left     <= axi.arlen;
                        transaction_id <= axi.arid;

                        burst_status <= validate_burst(
                            axi.araddr,
                            axi.arlen,
                            axi.arsize,
                            axi.arburst
                        );

                        read_status <= validate_burst(
                            axi.araddr,
                            axi.arlen,
                            axi.arsize,
                            axi.arburst
                        );

                        prefer_read <= 0;

                        if (validate_burst(
                            axi.araddr,
                            axi.arlen,
                            axi.arsize,
                            axi.arburst
                        ) == OKAY) begin
                            state <= READ_REQ;
                        end else begin
                            read_buffer <= 0;
                            state <= READ_RESP;
                        end
                    end
                end

                WRITE_DATA: begin

                    if (axi.wvalid && axi.wready) begin

                        write_buffer  <= axi.wdata;
                        strobe_buffer <= axi.wstrb;

                        if (axi.wlast != (beats_left == 0))
                            if (write_status == OKAY)
                                write_status <= SLVERR;

                        if (burst_status != OKAY) begin

                            if (beats_left == 0)
                                state <= WRITE_RESP;
                            else begin
                                beats_left <= beats_left - 1;
                                current_addr <= current_addr + 4;
                            end

                        end else begin
                            state <= WRITE_REQ;
                        end
                    end
                end

                WRITE_REQ: begin
                    if (mem_valid && mem_ready)
                        state <= WRITE_WAIT;
                end

                WRITE_WAIT: begin

                    if (mem_rvalid && mem_rready) begin

                        if (mem_error &&
                            write_status == OKAY)
                            write_status <= SLVERR;

                        if (beats_left == 0) begin
                            state <= WRITE_RESP;
                        end else begin
                            beats_left <= beats_left - 1;
                            current_addr <= current_addr + 4;
                            state <= WRITE_DATA;
                        end
                    end
                end

                WRITE_RESP: begin
                    if (axi.bvalid && axi.bready)
                        state <= IDLE;
                end

                READ_REQ: begin
                    if (mem_valid && mem_ready)
                        state <= READ_WAIT;
                end

                READ_WAIT: begin

                    if (mem_rvalid && mem_rready) begin

                        read_buffer <= mem_error ?
                                       32'b0 : mem_rdata;

                        read_status <= mem_error ?
                                       SLVERR : OKAY;

                        state <= READ_RESP;
                    end
                end

                READ_RESP: begin

                    if (axi.rvalid && axi.rready) begin

                        if (beats_left == 0) begin
                            state <= IDLE;
                        end else begin

                            beats_left <= beats_left - 1;
                            current_addr <= current_addr + 4;

                            if (burst_status != OKAY) begin
                                read_buffer <= 0;
                                read_status <= burst_status;
                                state <= READ_RESP;
                            end else begin
                                state <= READ_REQ;
                            end
                        end
                    end
                end

                default: state <= IDLE;

            endcase
        end
    end

endmodule
