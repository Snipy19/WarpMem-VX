
`ifndef AXI_VIRTUAL_SEQ_SVH
`define AXI_VIRTUAL_SEQ_SVH

class axi_virtual_seq extends
    uvm_sequence #(uvm_sequence_item);

    `uvm_object_utils(axi_virtual_seq)

    `uvm_declare_p_sequencer(
        axi_virtual_sequencer
    )

    bit enable_random = 1;
    bit enable_stress = 1;
    bit enable_errors = 1;

    int unsigned random_iterations = 1000;
    int unsigned stress_transactions = 1024;
    int unsigned error_repetitions = 16;

    function new(
        string name = "axi_virtual_seq"
    );

        super.new(name);

    endfunction

    // Initialization on one port

    task run_init(int p);

        axi_init_seq seq;

        seq = axi_init_seq::type_id::create(
            $sformatf("init_%0d",p)
        );

        seq.start(p_sequencer.port_seqr[p]);

    endtask

    // Random traffic on one port

    task run_random(int p);

        axi_random_seq seq;

        seq = axi_random_seq::type_id::create(
            $sformatf("random_%0d",p)
        );

        seq.num_iterations = random_iterations;

        seq.start(p_sequencer.port_seqr[p]);

    endtask

    // Stress traffic on one port

    task run_stress(int p);

        axi_stress_seq seq;

        seq = axi_stress_seq::type_id::create(
            $sformatf("stress_%0d",p)
        );

        seq.num_transactions =
            stress_transactions;

        seq.start(p_sequencer.port_seqr[p]);

    endtask

    // Error traffic on one port

    task run_errors(int p);

        axi_error_seq seq;

        seq = axi_error_seq::type_id::create(
            $sformatf("errors_%0d",p)
        );

        seq.repetitions = error_repetitions;

        seq.start(p_sequencer.port_seqr[p]);

    endtask

    virtual task body();

        foreach (p_sequencer.port_seqr[p])

            if (p_sequencer.port_seqr[p] == null)

                `uvm_fatal(
                    "VSEQ_NULL",
                    $sformatf(
                        "Sequencer %0d missing",p
                    )
                )

        `uvm_info(
            "VSEQ",
            "PHASE 1: MEMORY INITIALIZATION",
            UVM_NONE
        )

        fork

            run_init(0);
            run_init(1);
            run_init(2);
            run_init(3);

        join

        if (enable_random) begin

            `uvm_info(
                "VSEQ",
                "PHASE 2: CONSTRAINED RANDOM",
                UVM_NONE
            )

            fork

                run_random(0);
                run_random(1);
                run_random(2);
                run_random(3);

            join

        end

        if (enable_stress) begin

            `uvm_info(
                "VSEQ",
                "PHASE 3: OUTSTANDING STRESS",
                UVM_NONE
            )

            fork

                run_stress(0);
                run_stress(1);
                run_stress(2);
                run_stress(3);

            join

        end

        if (enable_errors) begin

            `uvm_info(
                "VSEQ",
                "PHASE 4: ERROR INJECTION",
                UVM_NONE
            )

            fork

                run_errors(0);
                run_errors(1);
                run_errors(2);
                run_errors(3);

            join

        end

        `uvm_info(
            "VSEQ",
            "ALL ENABLED PHASES COMPLETED",
            UVM_NONE
        )

    endtask

endclass

`endif
