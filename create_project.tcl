set root [file normalize [file dirname [info script]]]
create_project GPU_Memory_Final [file join $root vivado_build] -part xc7k325tffg900-2
add_files [list [file join $root rtl memory_bank.sv] [file join $root rtl banked_memory.sv]]
add_files -fileset constrs_1 [file join $root constraints clock.xdc]
add_files -fileset sim_1 [file join $root tb tb_native.sv]
set_property top banked_memory [get_filesets sources_1]
set_property top tb_native [get_filesets sim_1]
set_property xsim.simulate.runtime all [get_filesets sim_1]
set_property target_simulator XSim [current_project]
puts "READY: Run Behavioral Simulation, then Run Synthesis."
