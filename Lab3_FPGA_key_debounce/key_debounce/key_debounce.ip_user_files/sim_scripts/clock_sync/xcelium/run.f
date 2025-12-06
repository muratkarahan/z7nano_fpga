-makelib xcelium_lib/xil_defaultlib -sv \
  "C:/Xilinx/Vivado/2018.3/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
-endlib
-makelib xcelium_lib/xpm \
  "C:/Xilinx/Vivado/2018.3/data/ip/xpm/xpm_VCOMP.vhd" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  "../../../../key_debounce.srcs/sources_1/ip/clock_sync/clock_sync_clk_wiz.v" \
  "../../../../key_debounce.srcs/sources_1/ip/clock_sync/clock_sync.v" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  glbl.v
-endlib

