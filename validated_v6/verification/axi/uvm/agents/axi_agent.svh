
`ifndef AXI_AGENT_SVH
`define AXI_AGENT_SVH

class axi_agent extends uvm_agent;

    `uvm_component_utils(axi_agent)

    axi_config cfg;

    axi_sequencer sequencer;
    axi_driver driver;
    axi_monitor monitor;

    uvm_analysis_port #(axi_transaction) ap;

    function new(
        string name,
        uvm_component parent
    );

        super.new(name,parent);

        ap = new("ap",this);

    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        // Retrieve agent configuration

        if (!uvm_config_db #(axi_config)::get(
            this,"","cfg",cfg))

            `uvm_fatal(
                "AGENT_CFG",
                "AXI agent configuration missing"
            )

        // Monitor is always instantiated

        uvm_config_db #(axi_config)::set(
            this,"monitor","cfg",cfg
        );

        monitor =
            axi_monitor::type_id::create(
                "monitor",this
            );

        // Active agents drive and monitor traffic

        if (cfg.is_active == UVM_ACTIVE) begin

            uvm_config_db #(axi_config)::set(
                this,"sequencer","cfg",cfg
            );

            uvm_config_db #(axi_config)::set(
                this,"driver","cfg",cfg
            );

            sequencer =
                axi_sequencer::type_id::create(
                    "sequencer",this
                );

            driver =
                axi_driver::type_id::create(
                    "driver",this
                );

        end

    endfunction

    function void connect_phase(uvm_phase phase);

        super.connect_phase(phase);

        // Forward observed transactions

        monitor.ap.connect(ap);

        // Connect driver to sequencer

        if (cfg.is_active == UVM_ACTIVE) begin

            driver.seq_item_port.connect(
                sequencer.seq_item_export
            );

        end

    endfunction

    function void report_phase(uvm_phase phase);

        super.report_phase(phase);

        `uvm_info(
            "AGENT_REPORT",
            $sformatf(
                "PORT=%0d MODE=%s",
                cfg.port_id,
                cfg.is_active == UVM_ACTIVE ?
                "ACTIVE" : "PASSIVE"
            ),
            UVM_LOW
        )

    endfunction

endclass

`endif
