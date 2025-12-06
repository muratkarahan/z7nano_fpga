set_property SRC_FILE_INFO {cfile:f:/Z7-Nano/arp/arp.srcs/sources_1/ip/delay_clock/delay_clock.xdc rfile:../../../arp.srcs/sources_1/ip/delay_clock/delay_clock.xdc id:1 order:EARLY scoped_inst:inst} [current_design]
current_instance inst
set_property src_info {type:SCOPED_XDC file:1 line:57 export:INPUT save:INPUT read:READ} [current_design]
set_input_jitter [get_clocks -of_objects [get_ports clk_in1]] 0.2
