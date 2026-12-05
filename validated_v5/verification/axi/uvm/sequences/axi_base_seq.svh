
`ifndef AXI_BASE_SEQ_SVH
`define AXI_BASE_SEQ_SVH

class axi_base_seq extends
    uvm_sequence #(axi_transaction);

    `uvm_object_utils(axi_base_seq)

    `uvm_declare_p_sequencer(axi_sequencer)

    axi_config cfg;

    int unsigned sent_count = 0;
    int unsigned received_count = 0;

    function new(
        string name = "axi_base_seq"
    );

        super.new(name);

        set_response_queue_depth(-1);

    endfunction

    virtual task pre_body();

        cfg = p_sequencer.cfg;

        if (cfg == null)

            `uvm_fatal(
                "SEQ_CFG",
                "Sequence configuration missing"
            )

    endtask

    // Submit without waiting for completion

    task submit(
        axi_transaction tr
    );

        tr.port_id = cfg.port_id;

        start_item(tr);
        finish_item(tr);

        sent_count++;

    endtask

    // Wait for a specific number of responses

    task drain(
        int unsigned count
    );

        axi_transaction rsp;

        repeat (count) begin

            get_response(rsp);

            received_count++;

            if (!rsp.completed)

                `uvm_error(
                    "SEQ_INCOMPLETE",
                    "Incomplete response received"
                )

            if (rsp.resp !==
                rsp.expected_response())

                `uvm_error(
                    "SEQ_RESPONSE",
                    rsp.convert2string()
                )

        end

    endtask

    // Wait for all submitted requests

    task drain_all();

        if (sent_count > received_count)

            drain(sent_count-received_count);

    endtask

    // Create a directed legal transaction

    function axi_transaction make_burst(

        bit operation,
        bit [31:0] address,
        int unsigned beats,
        bit [3:0] txn_id,
        bit [3:0] mask

    );

        axi_transaction tr;

        tr = axi_transaction::type_id::create(
            "directed_burst"
        );

        tr.port_id = cfg.port_id;

        tr.is_write = operation;
        tr.addr = address;
        tr.len = beats-1;

        tr.id = txn_id;
        tr.size = 3'd2;
        tr.burst = 2'b01;

        tr.data = new[beats];
        tr.strb = new[beats];

        tr.addr_delay = 0;
        tr.data_delay = 0;
        tr.resp_delay = 0;

        foreach (tr.data[i]) begin

            tr.data[i] = $urandom();

            tr.strb[i] = mask;

        end

        return tr;

    endfunction

    virtual task post_body();

        drain_all();

        `uvm_info(
            "SEQUENCE_REPORT",
            $sformatf(
                "PORT=%0d SENT=%0d RECEIVED=%0d",
                cfg.port_id,
                sent_count,
                received_count
            ),
            UVM_LOW
        )

    endtask

endclass

`endif
