`timescale 1ns/1ps
module tb_xstate;
  logic clk=0, rst_n=0;
  logic [3:0] valid=0, wr=0, rready=0;
  logic [3:0][31:0] addr='0,wdata='0;
  logic [3:0][3:0] strb='0;
  wire [3:0] ready,rvalid,error;
  wire [3:0][31:0] rdata;
  integer checks=0;
  logic [31:0] d;
  logic e;
  always #5 clk=~clk;
  banked_memory #(.MUTATION(0)) dut(.*);
  task automatic check(input bit ok,input string name);
    if (!ok) $fatal(1,"XSTATE_FAIL %s",name);
    checks++; $display("XSTATE_CHECK_PASS %s",name);
  endtask
  task automatic reset_core;
    @(negedge clk); rst_n=0; valid=0; rready=0;
    repeat(4) @(negedge clk);
    check(ready===4'b0 && rvalid===4'b0 && error===4'b0 && rdata==='0,"reset outputs known");
    rst_n=1;
    @(negedge clk);
    check(ready===4'hf && rvalid===4'b0,"reset release ready");
  endtask
  task automatic issue(input int p,input bit w,input logic [31:0] a,input logic [31:0] data,input logic [3:0] mask);
    @(negedge clk); valid[p]=1; wr[p]=w; addr[p]=a; wdata[p]=data; strb[p]=mask;
    do @(posedge clk); while(ready[p]!==1'b1);
    @(negedge clk); valid[p]=0;
    while(rvalid[p]!==1'b1) @(negedge clk);
  endtask
  task automatic transact(input int p,input bit w,input logic [31:0] a,input logic [31:0] data,input logic [3:0] mask,output logic [31:0] result,output logic err);
    issue(p,w,a,data,mask);
    result=rdata[p]; err=error[p];
    rready[p]=1;
    @(negedge clk); rready[p]=0;
  endtask
  always @(negedge clk) if(rst_n===1'b1) begin
    if($isunknown(ready)||$isunknown(rvalid)||$isunknown(error)) $fatal(1,"XSTATE_FAIL unknown control");
  end
  initial begin
    reset_core();
    for(int p=0;p<4;p++) begin
      transact(p,0,32'h100+p*32,0,0,d,e);
      check(d===32'hxxxxxxxx && e===0,$sformatf("P%0d unwritten word unknown",p));
      transact(p,1,32'h100+p*32,32'h12345678,4'hf,d,e);
      check(d===0 && e===0,$sformatf("P%0d write response",p));
      transact(p,0,32'h100+p*32,0,0,d,e);
      check(d===32'h12345678 && e===0,$sformatf("P%0d initialized word",p));
      transact(p,1,32'h200+p*32,32'h11223344,4'b0101,d,e);
      check(d===0 && e===0,$sformatf("P%0d partial write response",p));
      transact(p,0,32'h200+p*32,0,0,d,e);
      check(d===32'hxx22xx44 && e===0,$sformatf("P%0d partial unknown bytes",p));
      transact(p,1,32'h200+p*32,32'h55667788,4'b1010,d,e);
      check(d===0 && e===0,$sformatf("P%0d remaining write response",p));
      transact(p,0,32'h200+p*32,0,0,d,e);
      check(d===32'h55227744 && e===0,$sformatf("P%0d all bytes known",p));
      transact(p,0,32'h8000,0,0,d,e);
      check(d===0 && e===1,$sformatf("P%0d out of range",p));
      transact(p,0,32'h101,0,0,d,e);
      check(d===0 && e===1,$sformatf("P%0d unaligned",p));
    end
    issue(0,0,32'h100,0,0);
    repeat(3) begin @(negedge clk); check(rvalid[0]===1 && rdata[0]===32'h12345678 && error[0]===0,"stalled response stable"); end
    reset_core();
    repeat(10) begin @(negedge clk); check(rvalid===0,"no stale response"); end
    for(int p=0;p<4;p++) begin
      transact(p,0,32'h100+p*32,0,0,d,e);
      check(d===32'h12345678 && e===0,$sformatf("P%0d reset retention",p));
      transact(p,1,32'h300+p*32,32'hcafef00d,4'hf,d,e);
      check(d===0 && e===0,$sformatf("P%0d recovery write",p));
      transact(p,0,32'h300+p*32,0,0,d,e);
      check(d===32'hcafef00d && e===0,$sformatf("P%0d recovery read",p));
    end
    $display("XSTATE_PASS CHECKS=%0d",checks); $finish;
  end
  initial begin #100000; $fatal(1,"XSTATE_FAIL watchdog"); end
endmodule
