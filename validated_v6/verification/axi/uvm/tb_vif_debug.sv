`timescale 1ns/1ps

module tb_vif_debug;

    import uvm_pkg::*;

    logic clk = 0;
    logic rst_n = 0;

    always #5 clk = ~clk;

    axi_if bus[0:3](clk, rst_n);

    class vif_debug_test extends uvm_test;

        virtual axi_if vifs[4];

        function new(
            string name,
            uvm_component parent
        );
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);

            super.build_phase(phase);

            for (int i = 0; i < 4; i++) begin

                if (!uvm_config_db#(virtual axi_if)::get(
                    this,
                    "",
                    $sformatf("vif_%0d", i),
                    vifs[i]
                )) begin

                    $fatal(1, "VIF_GET_FAILED PORT=%0d", i);

                end

                $display("VIF_GET_PASS PORT=%0d", i);

            end

        endfunction

    endclass

    vif_debug_test test_handle;

    initial begin

        uvm_config_db#(virtual axi_if)::set(
            null, "uvm_test_top", "vif_0", bus[0]
        );

        uvm_config_db#(virtual axi_if)::set(
            null, "uvm_test_top", "vif_1", bus[1]
        );

        uvm_config_db#(virtual axi_if)::set(
            null, "uvm_test_top", "vif_2", bus[2]
        );

        uvm_config_db#(virtual axi_if)::set(
            null, "uvm_test_top", "vif_3", bus[3]
        );

        test_handle = new("uvm_test_top", null);

        run_test();

    end

    initial begin

        #100;
        rst_n = 1;

        #100;
        $finish;

    end

endmodule