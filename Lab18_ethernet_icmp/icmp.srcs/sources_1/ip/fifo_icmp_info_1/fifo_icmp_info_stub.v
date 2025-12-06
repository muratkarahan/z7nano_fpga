// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.3 (win64) Build 2405991 Thu Dec  6 23:38:27 MST 2018
// Date        : Wed Apr 12 19:15:43 2023
// Host        : DESKTOP-HBA0QMH running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               f:/Z7-Nano/icmp/icmp.srcs/sources_1/ip/fifo_icmp_info_1/fifo_icmp_info_stub.v
// Design      : fifo_icmp_info
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-2
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "fifo_generator_v13_2_3,Vivado 2018.3" *)
module fifo_icmp_info(clk, srst, din, wr_en, rd_en, dout, full, empty)
/* synthesis syn_black_box black_box_pad_pin="clk,srst,din[112:0],wr_en,rd_en,dout[112:0],full,empty" */;
  input clk;
  input srst;
  input [112:0]din;
  input wr_en;
  input rd_en;
  output [112:0]dout;
  output full;
  output empty;
endmodule
