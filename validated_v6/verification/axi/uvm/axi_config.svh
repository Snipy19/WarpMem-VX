
`ifndef AXI_CONFIG_SVH
`define AXI_CONFIG_SVH

class axi_config extends uvm_object;

    `uvm_object_utils(axi_config)

    // Physical AXI interface

    virtual axi_if vif;

    // Agent identity

    int unsigned port_id = 0;

    // Active or passive agent

    uvm_active_passive_enum is_active =
        UVM_ACTIVE;

    // Outstanding transaction configuration

    int unsigned max_outstanding = 9;

    // Channel timeout protection

    int unsigned timeout_cycles = 10000;

    // Verification controls

    bit enable_checks = 1;

    bit enable_coverage = 1;

    bit enable_backpressure = 1;

    // Memory region configuration

    bit [31:0] region_base;

    bit [31:0] region_limit;

    function new(
        string name = "axi_config"
    );

        super.new(name);

    endfunction

    function void configure_port(
        int unsigned p
    );

        port_id = p;

        region_base = p * 8192;

        region_limit = region_base + 8191;

    endfunction

endclass

`endif
