set_property SRC_FILE_INFO {cfile:e:/demo/Z7_NANO/Z7_NANO_7020/02_FPGA_demo/Lab3_FPGA_key_debounce/key_debounce/key_debounce.srcs/sources_1/ip/clock_sync/clock_sync.xdc rfile:../../../key_debounce.srcs/sources_1/ip/clock_sync/clock_sync.xdc id:1 order:EARLY scoped_inst:inst} [current_design]
current_instance inst
set_property src_info {type:SCOPED_XDC file:1 line:57 export:INPUT save:INPUT read:READ} [current_design]
set_input_jitter [get_clocks -of_objects [get_ports clk_in1]] 0.2
