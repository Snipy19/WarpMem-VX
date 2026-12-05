
`ifndef AXI_STRESS_SEQ_SVH
`define AXI_STRESS_SEQ_SVH

class axi_stress_seq extends axi_base_seq;

    `uvm_object_utils(axi_stress_seq)

    int unsigned num_transactions = 1024;

    function new(
        string name = "axi_stress_seq"
    );

        super.new(name);

    endfunction

    virtual task body();

        axi_transaction tr;

        bit operation;

        bit [31:0] address;

        int unsigned slot;

        // Concurrent mixed read/write traffic

        for (int i=0;i<num_transactions;i++) begin

            operation = i % 2;

            slot = (i/2) % 256;

            if (operation)

                address =
                    cfg.region_base +
                    4096 + slot*16;

            else

                address =
                    cfg.region_base +
                    slot*16;

            tr = make_burst(

                operation,
                address,
                4,
                i % 16,
                4'hF

            );

            tr.addr_delay = 0;
            tr.data_delay = 0;

            // Force response backpressure

            tr.resp_delay =
                $urandom_range(8,16);

            submit(tr);

            if ((sent_count-received_count)
                >= cfg.max_outstanding)

                drain(1);

        end

        // Complete all writes before readback

        drain_all();

        // Verify the entire write region

        for (int i=0;i<256;i++) begin

            address =
                cfg.region_base +
                4096 + i*16;

            tr = make_burst(

                0,
                address,
                4,
                i % 16,
                4'hF

            );

            submit(tr);

            if ((sent_count-received_count)
                >= cfg.max_outstanding)

                drain(1);

        end

        drain_all();

        `uvm_info(
            "STRESS_SEQUENCE_DONE",
            $sformatf(
                "PORT=%0d MIXED_BURSTS=%0d READBACK_BURSTS=256",
                cfg.port_id,
                num_transactions
            ),
            UVM_LOW
        )

    endtask

endclass

`endif
