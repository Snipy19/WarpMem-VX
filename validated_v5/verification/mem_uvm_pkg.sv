package mem_uvm_pkg;
 import uvm_pkg::*;
 `include "uvm_macros.svh"
 class txn extends uvm_sequence_item;
  rand bit [1:0] port_id;
  rand bit wr;
  rand bit [31:0] addr,data;
  rand bit [3:0] strb;
  bit [31:0] actual; bit error;
  constraint legal {addr inside {[0:32764]}; addr[1:0]==0;}
  `uvm_object_utils(txn)
  function new(string name="txn"); super.new(name); endfunction
 endclass
 class stimulus extends uvm_sequence#(txn);
  `uvm_object_utils(stimulus)
  function new(string name="stimulus"); super.new(name); endfunction
  task body();
   txn t;
   for(int i=0;i<256;i++) begin
    t=txn::type_id::create("init"); start_item(t); t.addr=4*i; t.wr=1; t.strb=15; t.data=0; finish_item(t);
   end
   repeat(2000) begin
    t=txn::type_id::create("random"); start_item(t);
    if(!t.randomize() with {addr<1024;}) `uvm_fatal("RAND","randomize failed")
    finish_item(t);
   end
  endtask
 endclass
 class driver extends uvm_driver#(txn);
  `uvm_component_utils(driver)
  virtual mem_if v;
  function new(string n,uvm_component p); super.new(n,p); endfunction
  function void build_phase(uvm_phase phase); if(!uvm_config_db#(virtual mem_if)::get(this,"","vif",v)) `uvm_fatal("VIF","missing interface") endfunction
  task run_phase(uvm_phase phase);
   txn t; int p;
   v.rst_n=0; v.valid=0; v.wr=0; v.addr=0; v.wdata=0; v.strb=0; v.rready=0;
   repeat(3) @(negedge v.clk); v.rst_n=1;
   forever begin
    seq_item_port.get_next_item(t); p=int'(t.port_id);
    @(negedge v.clk); v.valid[p]=1; v.wr[p]=t.wr; v.addr[p]=t.addr; v.wdata[p]=t.data; v.strb[p]=t.strb;
    do @(posedge v.clk); while(!v.ready[p]);
    @(negedge v.clk); v.valid[p]=0; v.rready[p]=1;
    do @(posedge v.clk); while(!v.rvalid[p]);
    @(negedge v.clk); v.rready[p]=0; seq_item_port.item_done();
   end
  endtask
 endclass
 class monitor extends uvm_monitor;
  `uvm_component_utils(monitor)
  virtual mem_if v; uvm_analysis_port#(txn) ap; txn pending[4];
  function new(string n,uvm_component p); super.new(n,p); ap=new("ap",this); endfunction
  function void build_phase(uvm_phase phase); if(!uvm_config_db#(virtual mem_if)::get(this,"","vif",v)) `uvm_fatal("VIF","missing interface") endfunction
  task run_phase(uvm_phase phase);
   forever begin
    @(posedge v.clk);
    if(!v.rst_n) foreach(pending[p]) pending[p]=null;
    else for(int p=0;p<4;p++) begin
     if(v.rvalid[p] && v.rready[p]) begin
      if(pending[p]==null) `uvm_fatal("MON","unexpected response")
      pending[p].actual=v.rdata[p]; pending[p].error=v.error[p]; ap.write(pending[p]); pending[p]=null;
     end
     if(v.valid[p] && v.ready[p]) begin
      pending[p]=txn::type_id::create("observed"); pending[p].port_id=2'(p); pending[p].wr=v.wr[p]; pending[p].addr=v.addr[p]; pending[p].data=v.wdata[p]; pending[p].strb=v.strb[p];
     end
    end
   end
  endtask
 endclass
 class scoreboard extends uvm_subscriber#(txn);
  `uvm_component_utils(scoreboard)
  bit [31:0] model[bit[31:0]]; int checked;
  covergroup cg with function sample(bit wr,bit[2:0] bank,bit[1:0] port_id);
   cp_op: coverpoint wr; cp_bank: coverpoint bank; cp_port: coverpoint port_id;
   cross cp_op,cp_bank,cp_port;
  endgroup
  function new(string n,uvm_component p); super.new(n,p); cg=new; endfunction
  function void write(txn t);
   if(t.error) `uvm_error("SB","unexpected error")
   else if(t.wr) begin
    if(!model.exists(t.addr)) model[t.addr]=0;
    for(int j=0;j<4;j++) if(t.strb[j]) model[t.addr][8*j+:8]=t.data[8*j+:8];
   end else if(!model.exists(t.addr) || model[t.addr]!==t.actual) `uvm_error("SB",$sformatf("read mismatch at %h",t.addr))
   checked++; cg.sample(t.wr,t.addr[4:2],t.port_id);
  endfunction
  function void report_phase(uvm_phase phase); `uvm_info("SB",$sformatf("checked=%0d functional coverage=%0.2f",checked,cg.get_inst_coverage()),UVM_LOW) if(checked!=2256) `uvm_error("COUNT","missing transactions") endfunction
 endclass
 class mem_test extends uvm_test;
  `uvm_component_utils(mem_test)
  driver d; monitor m; scoreboard s; uvm_sequencer#(txn) q;
  function new(string n,uvm_component p); super.new(n,p); endfunction
  function void build_phase(uvm_phase phase); d=driver::type_id::create("d",this); m=monitor::type_id::create("m",this); s=scoreboard::type_id::create("s",this); q=new("q",this); endfunction
  function void connect_phase(uvm_phase phase); d.seq_item_port.connect(q.seq_item_export); m.ap.connect(s.analysis_export); endfunction
  task run_phase(uvm_phase phase); stimulus seq=stimulus::type_id::create("seq"); phase.raise_objection(this); seq.start(q); phase.drop_objection(this); endtask
 endclass
endpackage
