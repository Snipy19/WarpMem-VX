
`ifndef AXI_INIT_SEQ_SVH
`define AXI_INIT_SEQ_SVH

class axi_init_seq extends axi_base_seq;

    `uvm_object_utils(axi_init_seq)

    function new(
        string name = "axi_init_seq"
    );

        super.new(name);

    endfunction

    virtual task body();

        axi_transaction tr;

        bit [31:0] address;

        for (int i=0;i<128;i++) begin

            address =
                cfg.region_base + i*64;

            tr = make_burst(

                1,
                address,
                16,
                i % 16,
                4'hF

            );

            // Deterministic initialization pattern

            foreach (tr.data[b])

                tr.data[b] =
                    32'hA5000000 ^
                    (address + b*4);

            submit(tr);

            if ((sent_count-received_count)
                >= cfg.max_outstanding)

                drain(1);

        end

        drain_all();

        `uvm_info(
            "INIT_PASS",
            $sformatf(
                "PORT=%0d WORDS=2048 BURSTS=128",
                cfg.port_id
            ),
            UVM_LOW
        )

    endtask

endclass

`endif
