
`timescale 1ns/1ps

module axi_fifo #(
    parameter DATA_WIDTH = 49,
    parameter DEPTH = 4
)(
    input logic clk,
    input logic rst_n,

    input  logic                  push,
    input  logic [DATA_WIDTH-1:0]  push_data,

    input  logic                  pop,
    output logic [DATA_WIDTH-1:0]  pop_data,

    output logic full,
    output logic empty,

    output logic [$clog2(DEPTH+1)-1:0] occupancy
);

    localparam PTR_WIDTH =
        (DEPTH > 1) ? $clog2(DEPTH) : 1;

    logic [DATA_WIDTH-1:0] storage [0:DEPTH-1];

    logic [PTR_WIDTH-1:0] write_ptr;
    logic [PTR_WIDTH-1:0] read_ptr;

    logic push_fire;
    logic pop_fire;

    assign full  = (occupancy == DEPTH);
    assign empty = (occupancy == 0);

    assign pop_fire  = pop && !empty;
    assign push_fire = push && (!full || pop_fire);

    assign pop_data = empty
                    ? {DATA_WIDTH{1'b0}}
                    : storage[read_ptr];

    // Circular pointer management
    function automatic logic [PTR_WIDTH-1:0]
        next_ptr(input logic [PTR_WIDTH-1:0] ptr);

        if (ptr == DEPTH-1)
            return '0;
        else
            return ptr + 1'b1;

    endfunction

    always_ff @(posedge clk) begin

        if (!rst_n) begin

            write_ptr <= '0;
            read_ptr  <= '0;
            occupancy <= '0;

        end else begin

            // Enqueue
            if (push_fire) begin

                storage[write_ptr] <= push_data;
                write_ptr <= next_ptr(write_ptr);

            end

            // Dequeue
            if (pop_fire) begin

                read_ptr <= next_ptr(read_ptr);

            end

            // Simultaneous enqueue/dequeue
            case ({push_fire, pop_fire})

                2'b10:
                    occupancy <= occupancy + 1'b1;

                2'b01:
                    occupancy <= occupancy - 1'b1;

                default:
                    occupancy <= occupancy;

            endcase

        end

    end

endmodule
