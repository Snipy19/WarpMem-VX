`timescale 1ns/1ps
module banked_memory #(parameter MUTATION=0)(
 input logic clk,rst_n,input logic [3:0] valid,wr,
 input logic [3:0][31:0] addr,wdata,input logic [3:0][3:0] strb,
 output logic [3:0] ready,rvalid,input logic [3:0] rready,
 output logic [3:0][31:0] rdata,output logic [3:0] error);
 logic [1:0] rr[8];
 logic [7:0] en,we;
 logic [9:0] ba[8]; logic [31:0] bd[8],br[8]; logic [3:0] bs[8];
 logic [3:0] busy, pending, pending_write, pending_error;
 logic [2:0] pending_bank[4];
 logic [1:0] winner[8]; logic [7:0] grant;
 for(genvar b=0;b<8;b++) begin: banks
  memory_bank ram(clk,en[b],we[b],ba[b],bd[b],bs[b],br[b]);
 end
 always_comb begin
  ready='0; en='0; we='0; grant='0;
  for(int b=0;b<8;b++) begin
   winner[b]=0; ba[b]=0; bd[b]=0; bs[b]=0;
   for(int k=0;k<4;k++) begin
    int p; p=(int'(rr[b])+k)%4;
    if(!grant[b] && rst_n && valid[p] && !busy[p] && addr[p][4:2]==3'(b)) begin
     grant[b]=1; winner[b]=2'(p); ready[p]=1;
     en[b]=(addr[p]<32768 && addr[p][1:0]==0);
     we[b]=wr[p]; ba[b]=addr[p][14:5]; bd[b]=wdata[p]; bs[b]=(MUTATION==1)?4'hf:strb[p];
    end
   end
  end
 end
 always_ff @(posedge clk) begin
  if(!rst_n) begin
   busy<=0; pending<=0; rvalid<=0; rdata<=0; error<=0;
   pending_write<=0; pending_error<=0;
   for(int b=0;b<8;b++) rr[b]<=0;
   for(int p=0;p<4;p++) pending_bank[p]<=0;
  end else begin
   for(int p=0;p<4;p++) begin
    if(rvalid[p] && rready[p]) begin rvalid[p]<=0; busy[p]<=0; end
    if(pending[p]) begin
     pending[p]<=0; rvalid[p]<=1; error[p]<=pending_error[p];
     rdata[p]<= (pending_write[p] || pending_error[p])?32'b0:(br[pending_bank[p]] ^ ((MUTATION==2)?32'h1:32'h0));
    end
    if(valid[p] && ready[p]) begin
     busy[p]<=1; pending[p]<=1; pending_bank[p]<=addr[p][4:2];
     pending_write[p]<=wr[p]; pending_error[p]<=addr[p]>=32768 || addr[p][1:0]!=0;
    end
   end
   for(int b=0;b<8;b++) if(grant[b]) rr[b]<=winner[b]+2'd1;
  end
 end
endmodule
