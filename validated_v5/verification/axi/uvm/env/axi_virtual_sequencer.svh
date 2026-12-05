
`ifndef AXI_VIRTUAL_SEQUENCER_SVH
`define AXI_VIRTUAL_SEQUENCER_SVH

class axi_virtual_sequencer extends
    uvm_sequencer #(uvm_sequence_item);

    `uvm_component_utils(axi_virtual_sequencer)

    axi_sequencer port_seqr[4];

    function new(
        string name,
        uvm_component parent
    );

        super.new(name,parent);

    endfunction

endclass

`endif
