
`ifndef AXI_ENV_SVH
`define AXI_ENV_SVH

class axi_env extends uvm_env;

    `uvm_component_utils(axi_env)

    axi_agent agents[4];

    axi_config configs[4];

    axi_scoreboard scoreboard;

    axi_coverage coverage_collector;

    axi_virtual_sequencer virtual_seqr;

    function new(
        string name,
        uvm_component parent
    );

        super.new(name,parent);

    endfunction

    function void build_phase(uvm_phase phase);

        string agent_name;
        string config_name;

        super.build_phase(phase);

        scoreboard =
            axi_scoreboard::type_id::create(
                "scoreboard",this
            );

        coverage_collector =
            axi_coverage::type_id::create(
                "coverage_collector",this
            );

        virtual_seqr =
            axi_virtual_sequencer::type_id::create(
                "virtual_seqr",this
            );

        for (int p=0; p<4; p++) begin

            agent_name =
                $sformatf("agent_%0d",p);

            config_name =
                $sformatf("cfg_%0d",p);

            if (!uvm_config_db #(axi_config)::get(
                this,"",config_name,configs[p]))

                `uvm_fatal(
                    "ENV_CFG",
                    $sformatf(
                        "Configuration missing for port %0d",
                        p
                    )
                )

            uvm_config_db #(axi_config)::set(
                this,
                agent_name,
                "cfg",
                configs[p]
            );

            agents[p] =
                axi_agent::type_id::create(
                    agent_name,this
                );

        end

    endfunction

    function void connect_phase(uvm_phase phase);

        super.connect_phase(phase);

        for (int p=0; p<4; p++) begin

            agents[p].ap.connect(
                scoreboard.analysis_export
            );

            if (configs[p].enable_coverage)

                agents[p].ap.connect(
                    coverage_collector.analysis_export
                );

            if (configs[p].is_active == UVM_ACTIVE)

                virtual_seqr.port_seqr[p] =
                    agents[p].sequencer;

        end

    endfunction

endclass

`endif
