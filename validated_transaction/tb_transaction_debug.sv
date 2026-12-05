`timescale 1ns/1ps

module tb_transaction_debug;

    import uvm_pkg::*;
    `include "uvm_macros.svh"
    `include "axi_transaction.svh"

    axi_transaction original;
    axi_transaction cloned;

    integer checked = 0;
    integer read_count = 0;
    integer write_count = 0;

    bit [15:0] length_seen = 0;
    bit [15:0] id_seen = 0;
    bit [15:0] strobe_seen = 0;
    bit [7:0] bank_seen = 0;

    longint unsigned last_byte;

    initial begin

        for (int i = 0; i < 1000; i++) begin

            original = new("original");

            if (!original.randomize())
                $fatal(1,
                    "RANDOMIZATION_FAILED ITER=%0d", i);

            // Burst length validation

            if (original.num_beats() < 1 ||
                original.num_beats() > 16)
                $fatal(1, "INVALID_BURST_LENGTH");

            // Address alignment

            if (original.addr[1:0] != 0)
                $fatal(1, "UNALIGNED_ADDRESS");

            // Address range validation

            last_byte = original.addr;

            last_byte = last_byte +
                        original.num_beats()*4 - 1;

            if (last_byte >= 32768)
                $fatal(1, "ADDRESS_OUT_OF_RANGE");

            // AXI 4KB boundary validation

            if ((original.addr >> 12) !=
                (last_byte >> 12))
                $fatal(1, "BOUNDARY_CROSSING");

            // Dynamic array validation

            if (original.data.size() !=
                original.num_beats())
                $fatal(1, "DATA_ARRAY_SIZE");

            if (original.strb.size() !=
                original.num_beats())
                $fatal(1, "STROBE_ARRAY_SIZE");

            if (original.read_data.size() !=
                original.num_beats())
                $fatal(1, "READ_DATA_ARRAY_SIZE");

            if (original.read_resp.size() !=
                original.num_beats())
                $fatal(1, "READ_RESP_ARRAY_SIZE");

            // Response prediction

            if (original.expected_response() != 2'b00)
                $fatal(1, "RESPONSE_PREDICTION_FAILED");

            // Initialize response arrays

            for (int j = 0;
                 j < original.num_beats();
                 j++) begin

                original.read_data[j] = $urandom();
                original.read_resp[j] = 2'b00;

            end

            // Actual UVM transaction cloning

            if (!$cast(cloned, original.clone()))
                $fatal(1, "CLONE_FAILED");

            if (cloned.addr !== original.addr ||
                cloned.id !== original.id ||
                cloned.len !== original.len ||
                cloned.size !== original.size ||
                cloned.burst !== original.burst ||
                cloned.is_write !== original.is_write)
                $fatal(1, "CLONE_METADATA_MISMATCH");

            if (cloned.data.size() !=
                original.data.size() ||
                cloned.strb.size() !=
                original.strb.size() ||
                cloned.read_data.size() !=
                original.read_data.size() ||
                cloned.read_resp.size() !=
                original.read_resp.size())
                $fatal(1, "CLONE_ARRAY_SIZE_MISMATCH");

            for (int j = 0;
                 j < original.num_beats();
                 j++) begin

                if (cloned.data[j] !==
                    original.data[j])
                    $fatal(1, "CLONE_DATA_MISMATCH");

                if (cloned.strb[j] !==
                    original.strb[j])
                    $fatal(1, "CLONE_STROBE_MISMATCH");

                if (cloned.read_data[j] !==
                    original.read_data[j])
                    $fatal(1, "CLONE_READ_DATA_MISMATCH");

                if (cloned.read_resp[j] !==
                    original.read_resp[j])
                    $fatal(1, "CLONE_READ_RESP_MISMATCH");

                if (original.is_write)
                    strobe_seen[original.strb[j]] = 1;

            end

            // Coverage accounting

            length_seen[original.len] = 1;
            id_seen[original.id] = 1;
            bank_seen[original.bank_id()] = 1;

            if (original.is_write)
                write_count++;
            else
                read_count++;

            checked++;

        end

        $display("-----------------------------------");
        $display("AXI_TRANSACTION_DEBUG_PASS");
        $display("TRANSACTIONS_CHECKED=%0d", checked);
        $display("READ_COUNT=%0d", read_count);
        $display("WRITE_COUNT=%0d", write_count);

        $display("LENGTH_BINS=%0d/16",
                 $countones(length_seen));

        $display("ID_BINS=%0d/16",
                 $countones(id_seen));

        $display("STROBE_BINS=%0d/16",
                 $countones(strobe_seen));

        $display("BANK_BINS=%0d/8",
                 $countones(bank_seen));

        $display("CONSTRAINT_VALIDATION=PASS");
        $display("RESPONSE_PREDICTION=PASS");
        $display("DYNAMIC_ARRAY_VALIDATION=PASS");
        $display("ACTUAL_UVM_CLONE=PASS");
        $display("-----------------------------------");

        $finish;

    end

endmodule