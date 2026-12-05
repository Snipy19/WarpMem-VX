
`ifndef AXI_COVERAGE_SVH
`define AXI_COVERAGE_SVH

class axi_coverage extends
    uvm_subscriber #(axi_transaction);

    `uvm_component_utils(axi_coverage)

    longint unsigned sampled_transactions = 0;
    longint unsigned sampled_beats = 0;

    bit [63:0] port_op_bank_seen = 0;

    bit [15:0] strobe_seen = 0;
    bit [15:0] length_seen = 0;
    bit [15:0] id_seen = 0;

    // ==========================================
    // TRANSACTION LEVEL COVERAGE
    // ==========================================

    covergroup transaction_cg with function sample(

        int unsigned port,
        bit operation,
        int unsigned beats,
        bit [3:0] txn_id,
        bit [1:0] response

    );

        option.per_instance = 1;

        cp_port: coverpoint port {

            bins ports[] = {[0:3]};

        }

        cp_operation: coverpoint operation {

            bins read_op = {0};
            bins write_op = {1};

        }

        cp_length: coverpoint beats {

            bins lengths[] = {[1:16]};

        }

        cp_id: coverpoint txn_id {

            bins ids[] = {[0:15]};

        }

        cp_response: coverpoint response {

            bins okay = {2'b00};

            bins slave_error = {2'b10};

            bins decode_error = {2'b11};

            illegal_bins unexpected_exokay =
                {2'b01};

        }

        cross_port_op:
            cross cp_port, cp_operation;

        cross_op_length:
            cross cp_operation, cp_length;

        cross_port_id:
            cross cp_port, cp_id;

        cross_op_response:
            cross cp_operation, cp_response;

    endgroup


    // ==========================================
    // MEMORY ARCHITECTURE COVERAGE
    // ==========================================

    covergroup memory_cg with function sample(

        int unsigned port,
        bit operation,
        int unsigned bank,
        int unsigned row

    );

        option.per_instance = 1;

        cp_port: coverpoint port {

            bins ports[] = {[0:3]};

        }

        cp_operation: coverpoint operation {

            bins read_op = {0};
            bins write_op = {1};

        }

        cp_bank: coverpoint bank {

            bins banks[] = {[0:7]};

        }

        cp_row: coverpoint row {

            bins first_row = {0};

            bins low_rows = {[1:255]};

            bins mid_rows = {[256:767]};

            bins high_rows = {[768:1022]};

            bins last_row = {1023};

        }

        cross_port_op_bank:
            cross cp_port,
                  cp_operation,
                  cp_bank;

        cross_bank_op:
            cross cp_bank,
                  cp_operation;

    endgroup


    // ==========================================
    // BYTE STROBE COVERAGE
    // ==========================================

    covergroup strobe_cg with function sample(

        int unsigned port,
        bit [3:0] strobe,
        int unsigned bank

    );

        option.per_instance = 1;

        cp_port: coverpoint port {

            bins ports[] = {[0:3]};

        }

        cp_strobe: coverpoint strobe {

            bins masks[] = {[0:15]};

        }

        cp_bank: coverpoint bank {

            bins banks[] = {[0:7]};

        }

        cross_port_strobe:
            cross cp_port,
                  cp_strobe;

        cross_bank_strobe:
            cross cp_bank,
                  cp_strobe;

    endgroup


    // ==========================================
    // TRANSACTION LATENCY COVERAGE
    // ==========================================

    covergroup latency_cg with function sample(

        bit operation,
        int unsigned cycles

    );

        option.per_instance = 1;

        cp_operation: coverpoint operation {

            bins read_op = {0};
            bins write_op = {1};

        }

        cp_latency: coverpoint cycles {

            bins short_latency = {[1:20]};

            bins medium_latency = {[21:100]};

            bins long_latency = {[101:500]};

            bins heavy_latency = {[501:2000]};

            bins extreme_latency =
                {[2001:100000]};

        }

        cross_op_latency:
            cross cp_operation,
                  cp_latency;

    endgroup


    // ==========================================
    // CONSTRUCTOR
    // ==========================================

    function new(

        string name,
        uvm_component parent

    );

        super.new(name,parent);

        transaction_cg = new();

        memory_cg = new();

        strobe_cg = new();

        latency_cg = new();

    endfunction


    // ==========================================
    // ANALYSIS SUBSCRIBER
    // ==========================================

    // Argument name 't' matches uvm_subscriber
    // superclass virtual method declaration.

    virtual function void write(
        axi_transaction t
    );

        axi_transaction tr;

        int unsigned beat_addr;
        int unsigned bank;
        int unsigned row;
        int unsigned cross_index;

        tr = t;

        if (tr == null) begin

            `uvm_error(
                "COV_NULL",
                "Null transaction received"
            )

            return;

        end

        if (tr.port_id >= 4) begin

            `uvm_error(
                "COV_PORT",
                "Invalid port ID"
            )

            return;

        end

        sampled_transactions++;

        transaction_cg.sample(

            tr.port_id,
            tr.is_write,
            tr.num_beats(),
            tr.id,
            tr.resp

        );

        if (tr.num_beats() >= 1 &&
            tr.num_beats() <= 16)

            length_seen[tr.num_beats()-1] = 1;

        id_seen[tr.id] = 1;

        latency_cg.sample(

            tr.is_write,
            tr.latency_cycles

        );

        // Only successful legal transactions
        // contribute to memory coverage.

        if (tr.resp !== 2'b00 ||
            tr.expected_response() != 2'b00)

            return;

        for (int i=0;i<tr.num_beats();i++) begin

            beat_addr = tr.addr + i*4;

            bank = (beat_addr >> 2) & 7;

            row = (beat_addr >> 5) & 1023;

            sampled_beats++;

            memory_cg.sample(

                tr.port_id,
                tr.is_write,
                bank,
                row

            );

            cross_index =

                tr.port_id*16 +

                int'(tr.is_write)*8 +

                bank;

            if (cross_index < 64)

                port_op_bank_seen[cross_index] = 1;

            if (tr.is_write &&
                i < tr.strb.size()) begin

                strobe_cg.sample(

                    tr.port_id,
                    tr.strb[i],
                    bank

                );

                strobe_seen[tr.strb[i]] = 1;

            end

        end

    endfunction


    // ==========================================
    // FINAL COVERAGE REPORT
    // ==========================================

    function void report_phase(
        uvm_phase phase
    );

        real transaction_cov;
        real memory_cov;
        real strobe_cov;
        real latency_cov;

        real functional_cov;

        super.report_phase(phase);

        transaction_cov =
            transaction_cg.get_inst_coverage();

        memory_cov =
            memory_cg.get_inst_coverage();

        strobe_cov =
            strobe_cg.get_inst_coverage();

        latency_cov =
            latency_cg.get_inst_coverage();

        // Custom equal-weight aggregate.
        // Latency is reported separately.

        functional_cov =

            (transaction_cov +
             memory_cov +
             strobe_cov)/3.0;

        `uvm_info(
            "COV_TRANSACTION",
            $sformatf(
                "TRANSACTION_COVERAGE=%0.2f%%",
                transaction_cov
            ),
            UVM_NONE
        )

        `uvm_info(
            "COV_MEMORY",
            $sformatf(
                "MEMORY_COVERAGE=%0.2f%%",
                memory_cov
            ),
            UVM_NONE
        )

        `uvm_info(
            "COV_STROBE",
            $sformatf(
                "STROBE_COVERAGE=%0.2f%%",
                strobe_cov
            ),
            UVM_NONE
        )

        `uvm_info(
            "COV_LATENCY",
            $sformatf(
                "LATENCY_COVERAGE=%0.2f%%",
                latency_cov
            ),
            UVM_NONE
        )

        `uvm_info(
            "COV_CROSS",
            $sformatf(
                "PORT_OP_BANK_BINS=%0d/64",
                $countones(port_op_bank_seen)
            ),
            UVM_NONE
        )

        `uvm_info(
            "COV_MASKS",
            $sformatf(
                "STROBE_BINS=%0d/16 LENGTH_BINS=%0d/16 ID_BINS=%0d/16",
                $countones(strobe_seen),
                $countones(length_seen),
                $countones(id_seen)
            ),
            UVM_NONE
        )

        `uvm_info(
            "COV_SAMPLES",
            $sformatf(
                "TRANSACTIONS=%0d MEMORY_BEATS=%0d",
                sampled_transactions,
                sampled_beats
            ),
            UVM_NONE
        )

        `uvm_info(
            "COV_FINAL",
            $sformatf(
                "FUNCTIONAL_COVERAGE=%0.2f%%",
                functional_cov
            ),
            UVM_NONE
        )

        // Report uncovered architectural bins

        for (int p=0;p<4;p++) begin

            for (int op=0;op<2;op++) begin

                for (int b=0;b<8;b++) begin

                    if (!port_op_bank_seen[
                        p*16+op*8+b])

                        `uvm_info(
                            "COV_HOLE",
                            $sformatf(
                                "MISSING PORT=%0d OP=%0d BANK=%0d",
                                p,
                                op,
                                b
                            ),
                            UVM_LOW
                        )

                end

            end

        end

    endfunction

endclass

`endif
