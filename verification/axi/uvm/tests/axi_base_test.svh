
`ifndef AXI_BASE_TEST_SVH
`define AXI_BASE_TEST_SVH

class axi_base_test extends uvm_test;

    `uvm_component_utils(axi_base_test)

    axi_env env;

    axi_config configs[4];

    virtual axi_if vifs[4];

    bit enable_random = 1;
    bit enable_stress = 1;
    bit enable_errors = 1;

    int unsigned random_iterations = 1000;
    int unsigned stress_transactions = 1024;
    int unsigned error_repetitions = 16;

    function new(
        string name,
        uvm_component parent
    );

        super.new(name,parent);

    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        for (int p=0; p<4; p++) begin

            if (!uvm_config_db #(virtual axi_if)::get(
                this,
                "",
                $sformatf("vif_%0d",p),
                vifs[p]
            ))

                `uvm_fatal(
                    "TEST_VIF",
                    $sformatf(
                        "Interface missing for port %0d",
                        p
                    )
                )

            configs[p] =
                axi_config::type_id::create(
                    $sformatf("config_%0d",p)
                );

            configs[p].vif = vifs[p];

            configs[p].configure_port(p);

            configs[p].is_active = UVM_ACTIVE;

            configs[p].max_outstanding = 9;

            configs[p].timeout_cycles = 10000;

            configs[p].enable_checks = 1;
            configs[p].enable_coverage = 1;
            configs[p].enable_backpressure = 1;

            uvm_config_db #(axi_config)::set(
                this,
                "env",
                $sformatf("cfg_%0d",p),
                configs[p]
            );

        end

        env = axi_env::type_id::create(
            "env",this
        );

    endfunction

    function void end_of_elaboration_phase(
        uvm_phase phase
    );

        super.end_of_elaboration_phase(phase);

        uvm_top.print_topology();

    endfunction

    virtual task run_phase(uvm_phase phase);

        axi_virtual_seq seq;

        phase.raise_objection(this);

        seq = axi_virtual_seq::type_id::create(
            "master_virtual_sequence"
        );

        seq.enable_random = enable_random;
        seq.enable_stress = enable_stress;
        seq.enable_errors = enable_errors;

        seq.random_iterations =
            random_iterations;

        seq.stress_transactions =
            stress_transactions;

        seq.error_repetitions =
            error_repetitions;

        seq.start(env.virtual_seqr);

        repeat (20)
            @(posedge vifs[0].clk);

        phase.drop_objection(this);

    endtask

endclass


// Quick integration test

class axi_smoke_test extends axi_base_test;

    `uvm_component_utils(axi_smoke_test)

    function new(
        string name,
        uvm_component parent
    );

        super.new(name,parent);

        random_iterations = 16;
        stress_transactions = 32;
        error_repetitions = 1;

    endfunction

endclass


// Full constrained-random test

class axi_random_test extends axi_base_test;

    `uvm_component_utils(axi_random_test)

    function new(
        string name,
        uvm_component parent
    );

        super.new(name,parent);

        enable_stress = 0;
        enable_errors = 0;

        random_iterations = 2000;

    endfunction

endclass


// Outstanding transaction stress test

class axi_stress_test extends axi_base_test;

    `uvm_component_utils(axi_stress_test)

    function new(
        string name,
        uvm_component parent
    );

        super.new(name,parent);

        enable_random = 0;
        enable_errors = 0;

        stress_transactions = 4096;

    endfunction

endclass


// Negative protocol and address test

class axi_error_test extends axi_base_test;

    `uvm_component_utils(axi_error_test)

    function new(
        string name,
        uvm_component parent
    );

        super.new(name,parent);

        enable_random = 0;
        enable_stress = 0;

        error_repetitions = 64;

    endfunction

endclass


// Combined regression test

class axi_full_test extends axi_base_test;

    `uvm_component_utils(axi_full_test)

    function new(
        string name,
        uvm_component parent
    );

        super.new(name,parent);

        enable_random = 1;
        enable_stress = 1;
        enable_errors = 1;

    endfunction

endclass

`endif
