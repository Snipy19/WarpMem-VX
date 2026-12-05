onerror {quit -code 1}
vlib work
vlog -sv rtl/memory_bank.sv rtl/banked_memory.sv rtl/mem_if.sv verification/mem_uvm_pkg.sv verification/tb_top.sv
vsim work.tb_top -sv_seed 42
run -all
quit -f
