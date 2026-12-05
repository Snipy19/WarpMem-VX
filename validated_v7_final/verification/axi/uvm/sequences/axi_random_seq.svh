
`ifndef AXI_RANDOM_SEQ_SVH
`define AXI_RANDOM_SEQ_SVH

class axi_random_seq extends axi_base_seq;

    `uvm_object_utils(axi_random_seq)

    int unsigned num_iterations = 1000;

    function new(
        string name = "axi_random_seq"
    );

        super.new(name);

    endfunction

    virtual task body();

        axi_transaction wr_tr;
        axi_transaction rd_tr;

        bit [31:0] base_address;
        bit [31:0] limit_address;

        base_address = cfg.region_base;
        limit_address = cfg.region_limit;

        for (int i=0;i<num_iterations;i++) begin

            wr_tr =
                axi_transaction::type_id::create(
                    "random_write"
                );

            if (!wr_tr.randomize() with {

                is_write == 1;

                addr >= local::base_address;

                (64'(addr) +
                 ((64'(len)+1)*4)-1)
                    <= local::limit_address;

            })

                `uvm_fatal(
                    "RANDOMIZE_WRITE",
                    "Write randomization failed"
                )

            // Write and wait for completion

            submit(wr_tr);

            drain(1);

            // Read back exactly the written region

            rd_tr =
                axi_transaction::type_id::create(
                    "random_read"
                );

            if (!rd_tr.randomize() with {

                is_write == 0;

                addr == wr_tr.addr;

                len == wr_tr.len;

            })

                `uvm_fatal(
                    "RANDOMIZE_READ",
                    "Read randomization failed"
                )

            submit(rd_tr);

            drain(1);

        end

        `uvm_info(
            "RANDOM_SEQUENCE_DONE",
            $sformatf(
                "PORT=%0d WRITE_READ_PAIRS=%0d",
                cfg.port_id,
                num_iterations
            ),
            UVM_LOW
        )

    endtask

endclass

`endif
