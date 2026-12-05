`timescale 1ns/1ps
module tb_gls;
logic clk=0, rst_n=0;
always #2.778 clk=~clk;
logic [3:0] valid=0,wr=0,rready=0;
logic [3:0][31:0] addr=0,wdata=0;
logic [3:0][3:0] strb=0;
wire [3:0] ready,rvalid,error;
wire [3:0][31:0] rdata;
banked_memory dut(.clk(clk),.rst_n(rst_n),.valid(valid),.wr(wr),.ready(ready),.rvalid(rvalid),.rready(rready),.error(error),
.\addr[0] (addr[0]),
.\addr[1] (addr[1]),
.\addr[2] (addr[2]),
.\addr[3] (addr[3]),
.\wdata[0] (wdata[0]),
.\wdata[1] (wdata[1]),
.\wdata[2] (wdata[2]),
.\wdata[3] (wdata[3]),
.\strb[0] (strb[0]),
.\strb[1] (strb[1]),
.\strb[2] (strb[2]),
.\strb[3] (strb[3]),
.\rdata[0] (rdata[0]),
.\rdata[1] (rdata[1]),
.\rdata[2] (rdata[2]),
.\rdata[3] (rdata[3]));
integer checks=0;
logic [3:0][31:0] expected;
task automatic check(input bit ok,input string msg);
 if(!ok) $fatal(1,"GLS_FAIL %s time=%0t",msg,$time);
 checks++;
endtask
task automatic reset_core;
 @(negedge clk); rst_n=0; valid=0; rready=0;
 repeat(5) @(negedge clk);
 check(rvalid===0 && error===0 && ready===0,"reset outputs");
 rst_n=1;
 @(negedge clk); check(ready===4'hf,"reset ready");
endtask
task automatic batch(input bit write_op,input integer bank,input bit same_bank,input logic [3:0] mask,input bit invalid_addr,input integer stall);
 logic [3:0] seen;
 logic [3:0][31:0] held;
 @(negedge clk);
 check(ready===4'hf,"all ports ready");
 for(int p=0;p<4;p++) begin
 addr[p]=invalid_addr ? 32'h8000+4*p : p*8192+4*((bank+(same_bank?0:p))%8);
 wdata[p]=32'hA5C37E19 ^ (32'h11111111*p) ^ (bank*32'h01010101);
 strb[p]=mask;
 if(write_op && !invalid_addr) for(int j=0;j<4;j++) if(mask[j]) expected[p][8*j+:8]=wdata[p][8*j+:8];
 end
 wr={4{write_op}}; valid=4'hf; rready=0;
 @(posedge clk); @(negedge clk); valid=0;
 seen=0;
 for(int n=0;n<32;n++) begin
 if(rvalid===4'hf) begin seen=4'hf; break; end
 @(negedge clk);
 end
 check(seen===4'hf,"bounded four-port completion");
 held=rdata;
 for(int p=0;p<4;p++) begin
 check(error[p]===invalid_addr,$sformatf("P%0d error",p));
 check(rdata[p]===((write_op||invalid_addr)?32'b0:expected[p]),$sformatf("P%0d data expected=%h actual=%h",p,expected[p],rdata[p]));
 end
 repeat(stall) begin @(negedge clk); check(rvalid===4'hf && rdata===held && error==={4{invalid_addr}},"response stability"); end
 rready=4'hf;
 @(posedge clk); @(negedge clk); rready=0;
 check(rvalid===0,"responses consumed");
endtask
initial begin
 // Wait beyond the global startup reset in the generated glbl module.
 #200;
 reset_core();
 for(int b=0;b<8;b++) begin
 batch(1,b,1,4'hf,0,2);
 batch(0,b,1,0,0,3);
 // Complement the data before partial writes to exercise byte preservation.
 // The batch data pattern is fixed per bank; use a separate direct partial test below.
 end
 for(int b=0;b<8;b++) begin
 batch(1,b,0,4'hf,0,0);
 batch(0,b,0,0,0,1);
 end
 // Partial update on the last distinct-bank addresses, using different data.
 @(negedge clk);
 for(int p=0;p<4;p++) begin wdata[p]=~expected[p]; strb[p]=4'h5; expected[p][7:0]=wdata[p][7:0]; expected[p][23:16]=wdata[p][23:16]; end
 wr=4'hf; valid=4'hf;
 @(posedge clk); @(negedge clk); valid=0;
 for(int n=0;n<32 && rvalid!==4'hf;n++) @(negedge clk);
 check(rvalid===4'hf && error===0 && rdata===0,"partial write completion");
 rready=4'hf; @(posedge clk); @(negedge clk); rready=0;
 batch(0,7,0,0,0,2);
 reset_core();
 batch(0,7,0,0,0,2);
 batch(0,0,1,0,1,2);
 batch(1,0,1,4'hf,1,2);
 $display("GLS_PASS CHECKS=%0d",checks); $finish;
end
initial begin #100000; $fatal(1,"GLS watchdog timeout"); end
endmodule
