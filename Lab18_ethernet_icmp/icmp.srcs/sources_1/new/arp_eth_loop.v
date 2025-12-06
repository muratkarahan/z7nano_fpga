// --------------------------------------------------------------------
// Copyright (c) 2022 by MicroPhase Technologies Inc. 
// --------------------------------------------------------------------
//
// Permission:
//
//   MicroPhase grants permission to use and modify this code for use
//   in synthesis for all MicroPhase Development Boards.
//   Other use of this code, including the selling 
//   ,duplication, or modification of any portion is strictly prohibited.
//
// Disclaimer:
//
//   This VHDL/Verilog or C/C++ source code is intended as a design reference
//   which illustrates how these types of functions can be implemented.
//   It is the user's responsibility to verify their design for
//   consistency and functionality through the use of formal
//   verification methods.  MicroPhase provides no warranty regarding the use 
//   or functionality of this code.
//
// --------------------------------------------------------------------
//           
//                     MicroPhase Technologies Inc
//                     Shanghai, China
//
//                     web: http://www.microphase.cn/   
//                     email: support@microphase.cn
//
// --------------------------------------------------------------------
// --------------------------------------------------------------------
//   
// Major Functions:   
//
// --------------------------------------------------------------------
// --------------------------------------------------------------------
//
//  Revision History    
//  Date          By            Revision    Change Description
//---------------------------------------------------------------------
// 2022.07.18     Ao Guohua     1.0          Original
//                                                      
// --------------------------------------------------------------------
// --------------------------------------------------------------------
module arp_eth_loop  #(
            parameter BOARD_MAC_ADDR = 48'h00_11_22_33_44_55 ,       //目的的MAC地址
            parameter BOARD_IP_ADDR = {8'd192, 8'd168, 8'd0, 8'd5}  //FPGA IP地址
     )
     (
       input          rst         ,
      //rgmii数据输入接口
       input          gmii_rxc    ,
       input          gmii_rx_dv  ,
       input [7:0]    gmii_rd     ,
      //rgmii数据输出接口
       output         gmii_txc     ,
       output         gmii_tx_dv   ,
       output  [7:0]  gmii_td
    );
wire       fil_data_vld;
wire [7:0] fil_data    ;
wire       po_data_vld ;
wire [7:0] po_data     ;
wire       crc_last    ;
wire       crc_err     ;
wire [96:0]status      ;

arp_eth_rx  #(
            .BOARD_MAC_ADDR (BOARD_MAC_ADDR) , //目的的MAC地址
            .BOARD_IP_ADDR (BOARD_IP_ADDR)  //FPGA IP地址
     ) arp_eth_rx
     (
            .clk         (gmii_rxc  ),
            .rst         (rst       ),
            .gmii_rx_dv  (gmii_rx_dv  ),
            .gmii_rd     (gmii_rd     ),
            .status      (status)      ,
            .fil_data    (fil_data    ),
            .fil_data_vld(fil_data_vld) 
    );
arp_eth_tx  #(
            .BOARD_MAC_ADDR (BOARD_MAC_ADDR) , //目的的MAC地址
            .BOARD_IP_ADDR (BOARD_IP_ADDR)  //FPGA IP地址
     )   arp_eth_tx
      (
            .clk           (gmii_rxc),
            .rst           (rst),
            .fil_data_vld  (fil_data_vld),
            .fil_data      (fil_data),
            .status        (status)      ,
            .po_data_vld   (gmii_tx_dv),
            .po_data       (gmii_td)
    );
 
assign gmii_txc=gmii_rxc;

endmodule
