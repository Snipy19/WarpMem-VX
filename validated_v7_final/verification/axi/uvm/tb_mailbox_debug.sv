`timescale 1ns/1ps

module tb_mailbox_debug;

    import uvm_pkg::*;
    `include "uvm_macros.svh"

    class debug_transaction extends uvm_sequence_item;

        rand bit [31:0] addr;
        rand bit [31:0] data[];
        rand bit [3:0] strb[];

        constraint c_size {
            data.size() == 4;
            strb.size() == 4;
        }

        `uvm_object_utils_begin(debug_transaction)
            `uvm_field_int(addr, UVM_ALL_ON)
            `uvm_field_array_int(data, UVM_ALL_ON)
            `uvm_field_array_int(strb, UVM_ALL_ON)
        `uvm_object_utils_end

        function new(string name = "debug_transaction");
            super.new(name);
        endfunction

    endclass


    class mailbox_debug;

        mailbox #(debug_transaction) aw_queue;
        mailbox #(debug_transaction) w_queue;
        mailbox #(debug_transaction) b_queue;
        mailbox #(debug_transaction) ar_queue;
        mailbox #(debug_transaction) r_queue;

        semaphore credits;

        function new();

            aw_queue = new();
            w_queue  = new();
            b_queue  = new();
            ar_queue = new();
            r_queue  = new();

            credits = new(9);

        endfunction

        task run_test();

            debug_transaction original;
            debug_transaction cloned;
            debug_transaction received;

            for (int i = 0; i < 100; i++) begin

                credits.get(1);

                original = new("original");

                if (!original.randomize())
                    $fatal(1, "RANDOMIZATION_FAILED");

                original.addr = i * 4;

                if (!$cast(cloned, original.clone()))
                    $fatal(1, "CLONE_FAILED");

                aw_queue.put(cloned);

                aw_queue.get(received);

                w_queue.put(received);

                w_queue.get(received);

                b_queue.put(received);

                b_queue.get(received);

                ar_queue.put(received);

                ar_queue.get(received);

                r_queue.put(received);

                r_queue.get(received);

                if (received.addr !== original.addr)
                    $fatal(1, "ADDRESS_MISMATCH");

                if (received.data.size() != 4)
                    $fatal(1, "DATA_SIZE_MISMATCH");

                if (received.strb.size() != 4)
                    $fatal(1, "STROBE_SIZE_MISMATCH");

                for (int j = 0; j < 4; j++) begin

                    if (received.data[j] !== original.data[j])
                        $fatal(1, "DATA_MISMATCH");

                    if (received.strb[j] !== original.strb[j])
                        $fatal(1, "STROBE_MISMATCH");

                end

                credits.put(1);

            end

            $display("MAILBOX_DEBUG_PASS");
            $display("TRANSACTIONS_CHECKED=100");
            $display("MAILBOXES_VALIDATED=5");
            $display("SEMAPHORE_TEST=PASS");
            $display("UVM_CLONE_TEST=PASS");
            $display("DYNAMIC_ARRAY_TEST=PASS");

        endtask

    endclass

    mailbox_debug test_handle;

    initial begin

        test_handle = new();

        test_handle.run_test();

        $finish;

    end

endmodule