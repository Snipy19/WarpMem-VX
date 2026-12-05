
`ifndef AXI_SEQUENCER_SVH
`define AXI_SEQUENCER_SVH

class axi_sequencer extends
    uvm_sequencer #(axi_transaction);

    `uvm_component_utils(axi_sequencer)

    axi_config cfg;

    function new(
        string name,
        uvm_component parent
    );
        super.new(name,parent);
    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        if (!uvm_config_db #(axi_config)::get(
            this,"","cfg",cfg))
            `uvm_fatal("SEQ_CFG",
                       "AXI sequencer configuration missing")

    endfunction

endclass

`endif
