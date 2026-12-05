interface mem_if(input logic clk);
 logic rst_n;
 logic [3:0] valid,wr,ready,rvalid,rready,error;
 logic [3:0][31:0] addr,wdata,rdata;
 logic [3:0][3:0] strb;
endinterface
