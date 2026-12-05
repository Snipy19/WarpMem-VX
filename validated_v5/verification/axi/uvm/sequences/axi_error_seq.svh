
`ifndef AXI_ERROR_SEQ_SVH
`define AXI_ERROR_SEQ_SVH

class axi_error_seq extends axi_base_seq;

    `uvm_object_utils(axi_error_seq)

    int unsigned repetitions = 16;

    function new(string name = "axi_error_seq");
        super.new(name);
    endfunction

    virtual task body();

        axi_transaction tr;

        for (int i=0; i<repetitions; i++) begin

            for (int op=0; op<2; op++) begin

                for (int scenario=0; scenario<6;
                     scenario++) begin

                    tr = make_burst(
                        op,
                        cfg.region_base,
                        4,
                        i % 16,
                        4'hF
                    );

                    tr.legal_only = 0;

                    case (scenario)

                        // Out-of-range address
                        0: tr.addr = 32'h00008000;

                        // Unaligned address
                        1: tr.addr =
                            cfg.region_base + 1;

                        // Crossing 4 KB boundary
                        2: tr.addr =
                            cfg.region_base + 4092;

                        // Unsupported transfer size
                        3: tr.size = 3'd1;

                        // Unsupported FIXED burst
                        4: tr.burst = 2'b00;

                        // Unsupported WRAP burst
                        5: tr.burst = 2'b10;

                    endcase

                    tr.addr_delay =
                        $urandom_range(0,8);

                    tr.data_delay =
                        $urandom_range(0,8);

                    tr.resp_delay =
                        $urandom_range(0,16);

                    submit(tr);

                    if ((sent_count-received_count)
                        >= cfg.max_outstanding)
                        drain(1);

                end

            end

        end

        drain_all();

        // Verify that invalid writes did not
        // corrupt the initialized memory region.

        for (int i=0; i<128; i++) begin

            tr = make_burst(
                0,
                cfg.region_base + i*64,
                16,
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
            "ERROR_SEQUENCE_DONE",
            $sformatf(
                "PORT=%0d INVALID_BURSTS=%0d INTEGRITY_READBACK=128",
                cfg.port_id,
                repetitions*12
            ),
            UVM_LOW
        )

    endtask

endclass

`endif
