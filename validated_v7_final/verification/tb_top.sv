module tb_top;
 import uvm_pkg::*;
 import mem_uvm_pkg::*;
 bit clk=0; always #5 clk=~clk;
 mem_if bus(clk);
 banked_memory dut(clk,bus.rst_n,bus.valid,bus.wr,bus.addr,bus.wdata,bus.strb,bus.ready,bus.rvalid,bus.rready,bus.rdata,bus.error);
 initial begin uvm_config_db#(virtual mem_if)::set(null,"*","vif",bus); run_test("mem_test"); end
 for(genvar p=0;p<4;p++) begin
  assert property (@(posedge clk) disable iff(!bus.rst_n) bus.rvalid[p] && !bus.rready[p] |=> bus.rvalid[p] && $stable({bus.rdata[p],bus.error[p]}));
 end
 initial begin #1000000; $fatal(1,"timeout"); end
endmodule
