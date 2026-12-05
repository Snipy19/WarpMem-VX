`timescale 1ns/1ps
module tb_native;
 parameter MUTATION=0;
 logic clk=0,rst_n=0; always #2.5 clk=~clk;
 logic [3:0] valid=0,wr=0,ready,rvalid,rready=0,error;
 logic [3:0][31:0] addr=0,wdata=0,rdata;
 logic [3:0][3:0] strb=0;
 banked_memory #(.MUTATION(MUTATION)) dut(.*);
 logic [31:0] model[0:8191];
 int checked=0; int seed=42; int unsigned rng;
 bit [63:0] coverage_bits=0;
 function automatic int unsigned next_rand();
  rng=rng^(rng<<13); rng=rng^(rng>>17); rng=rng^(rng<<5); return rng;
 endfunction
 task automatic batch(input bit init_mode,input int base);
  logic [3:0] todo, responses; logic [3:0][31:0] expected; logic [3:0] exp_error;
  int word_idx;
  @(negedge clk); todo=15; responses=15; valid=15; rready=0;
  for(int p=0;p<4;p++) begin
   word_idx=init_mode?base+p:((next_rand()%256)*32+p*8+(next_rand()%8));
   addr[p]=word_idx*4; wr[p]=init_mode?1:1'(next_rand());
   wdata[p]=next_rand(); strb[p]=init_mode?15:4'(next_rand());
   if(!init_mode && next_rand()%32==0) addr[p]=32768+4*p;
  end
  while(responses!=0) begin
   @(posedge clk);
   for(int p=0;p<4;p++) begin
    if(valid[p] && ready[p]) begin
     todo[p]=0; exp_error[p]=addr[p]>=32768; expected[p]=0;
     if(!exp_error[p]) begin
      if(wr[p]) begin for(int j=0;j<4;j++) if(strb[p][j]) model[addr[p]>>2][8*j+:8]=wdata[p][8*j+:8]; end
      else expected[p]=model[addr[p]>>2];
      coverage_bits[int'(wr[p])*32+int'(addr[p][4:2])*4+p]=1;
     end
    end
    if(rvalid[p] && rready[p]) begin
     if(!responses[p] || todo[p] || error[p]!==exp_error[p] || rdata[p]!==expected[p]) $fatal(1,"Mismatch port=%0d addr=%h expected=%h actual=%h",p,addr[p],expected[p],rdata[p]);
     responses[p]=0; checked++;
    end
   end
   @(negedge clk); valid=todo; rready=4'(next_rand());
  end
  rready=0;
 endtask
 initial begin
  if($value$plusargs("SEED=%d",seed)) begin end
  rng=seed==0?1:seed;
  repeat(4) @(negedge clk); rst_n=1;
  for(int i=0;i<8192;i+=4) batch(1,i);
  repeat(2500) batch(0,0);
  $display("PASS checked=%0d seed=%0d cross_bins=%0d/64",checked,seed,$countones(coverage_bits)); $finish;
 end
 initial begin #2000000; $fatal(1,"TIMEOUT"); end
 for(genvar p=0;p<4;p++) begin
  assert property (@(posedge clk) disable iff(!rst_n) rvalid[p]&&!rready[p] |=> rvalid[p] && $stable({rdata[p],error[p]}));
 end
endmodule
