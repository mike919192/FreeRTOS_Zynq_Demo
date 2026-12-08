
#start_gui
#xhub::refresh_catalog [xhub::get_xstores xilinx_board_store]

set vivado_ver [version -short]
if {$::tcl_platform(platform) eq "windows"} {
    set user_vivado_dir [file normalize $::env(APPDATA)/Xilinx/Vivado]
} else {
    set user_vivado_dir [file normalize $::env(HOME)/.Xilinx/Vivado]
}
set board_repo [file join $user_vivado_dir $vivado_ver "xhub/board_store/xilinx_board_store"]
set_param board.repoPaths [list $board_repo]

#xhub::install [xhub::get_xitems avnet.com:xilinx_board_store:microzed_7020:1.3]
create_project MZ_Basic_System vivado -part xc7z020clg400-1
set_property board_part avnet.com:microzed_7020:part0:1.3 [current_project]
create_bd_design "System"
update_compile_order -fileset sources_1
startgroup
create_bd_cell -type ip -vlnv xilinx.com:ip:processing_system7:5.5 processing_system7_0
endgroup
apply_bd_automation -rule xilinx.com:bd_rule:processing_system7 -config {make_external "FIXED_IO, DDR" apply_board_preset "1" Master "Disable" Slave "Disable" }  [get_bd_cells processing_system7_0]
validate_bd_design
save_bd_design
make_wrapper -files [get_files vivado/MZ_Basic_System.srcs/sources_1/bd/System/System.bd] -top
add_files -norecurse vivado/MZ_Basic_System.gen/sources_1/bd/System/hdl/System_wrapper.v
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
open_run impl_1
write_hw_platform -fixed -include_bit -force -file vivado/System_wrapper.xsa
