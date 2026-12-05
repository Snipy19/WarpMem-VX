`timescale 1ns/1ps
module memory_bank(input logic clk,en,we,input logic [9:0] addr,input logic [31:0] wdata,input logic [3:0] strb,output logic [31:0] rdata);
 (* ram_style="block" *) logic [31:0] mem[0:1023];
 always_ff @(posedge clk) if(en) begin
   if(we) begin
     for(int j=0;j<4;j++) if(strb[j]) mem[addr][8*j+:8]<=wdata[8*j+:8];
   end else rdata<=mem[addr];
 end
endmodule
