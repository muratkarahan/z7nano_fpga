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
// 2022.07.21     Ao Guohua     1.0          Original
//                                                      
// --------------------------------------------------------------------
// --------------------------------------------------------------------
module eth_loop_top #(
            parameter BOARD_MAC_ADDR = 48'h00_11_22_33_44_55 ,       //目的的MAC地址
            parameter BOARD_IP_ADDR = {8'd192, 8'd168, 8'd0, 8'd5}  //FPGA IP地址
     )
     (
       input               clk         ,
       input               rst_n       ,
      //rgmii接口
       input               rgmii_rxc   ,
       input               rgmii_rx_ctl,
       input   [3:0]       rgmii_rd    ,
       output              rgmii_txc   ,
       output              rgmii_tx_ctl,
       output   [3:0]      rgmii_td    ,
       output              phy_rst_n   
    );
wire      clk_200m;
wire      gmii_rxc;   
wire      gmii_rx_dv; 
wire [7:0]gmii_rd; 
reg       gmii_txc  ;
reg       gmii_tx_dv;
reg  [7:0]gmii_td   ; 
wire      gmii_txc0  ;
wire      gmii_tx_dv0;
wire [7:0]gmii_td0   ; 
wire      gmii_txc1  ;
wire      gmii_tx_dv1;
wire [7:0]gmii_td1   ; 
wire      gmii_txc2  ;
wire      gmii_tx_dv2;
wire [7:0]gmii_td2   ;     
assign  phy_rst_n=1'b1;  
delay_clock delay_clock
   (
    // Clock out ports
    .clk_out1(clk_200m),     // output clk_out1
    // Status and control signals
    .resetn(rst_n), // input resetn
    .locked(),       // output locked
   // Clock in ports
    .clk_in1(clk));      // input clk_in1
rgmii_to_gmii rgmii_to_gmii(
    .idelay_clk  (clk_200m),
    .rst         (!rst_n), //复位信号
    //rgmii 接口
    .rgmii_rxc   (rgmii_rxc   ),
    .rgmii_rx_ctl(rgmii_rx_ctl),
    .rgmii_rd    (rgmii_rd    ),
    //gmii  接口  去掉了gmii_error   
    .gmii_rxc     (gmii_rxc   ),
    .gmii_rx_dv   (gmii_rx_dv ),
    .gmii_rx_err  (),
    .gmii_rd      (gmii_rd    )
    );

arp_eth_loop  #(
           .BOARD_MAC_ADDR (BOARD_MAC_ADDR),
           .BOARD_IP_ADDR  (BOARD_IP_ADDR)
     )arp_eth_loop
     (
       .rst          (!rst_n),
      //rgmii数据输入接口
       .gmii_rxc     (gmii_rxc  ),
       .gmii_rx_dv   (gmii_rx_dv),
       .gmii_rd      (gmii_rd   ),
      //rgmii数据输出接口
       .gmii_txc     (gmii_txc0  ),
       .gmii_tx_dv   (gmii_tx_dv0),
       .gmii_td      (gmii_td0   )
    );
udp_eth_loop #(
        .BOARD_MAC_ADDR (BOARD_MAC_ADDR),
        .BOARD_IP_ADDR  (BOARD_IP_ADDR)
   )udp_eth_loop
   (
        .rst         (!rst_n), //复位信号
        //gmii数据接受接口
        .gmii_rxc    (gmii_rxc  ),  
        .gmii_rx_dv  (gmii_rx_dv),
        .gmii_rd     (gmii_rd   ),
        //gmii数据发送接口
        .gmii_txc    (gmii_txc1  ),
        .gmii_tx_dv  (gmii_tx_dv1),
        .gmii_td     (gmii_td1   )
    );
icmp_eth_loop #(
        .BOARD_MAC_ADDR (BOARD_MAC_ADDR),
        .BOARD_IP_ADDR  (BOARD_IP_ADDR)
   )icmp_eth_loop
   (
        .rst         (!rst_n), //复位信号
        //gmii数据接受接口
        .gmii_rxc    (gmii_rxc  ),  
        .gmii_rx_dv  (gmii_rx_dv),
        .gmii_rd     (gmii_rd   ),
        //gmii数据发送接口
        .gmii_txc    (gmii_txc2  ),
        .gmii_tx_dv  (gmii_tx_dv2),
        .gmii_td     (gmii_td2   )
    );
always @(*) begin
    case ({gmii_tx_dv0,gmii_tx_dv1,gmii_tx_dv2})
        3'b100: 
               begin
                    gmii_txc  =gmii_txc0   ;
                    gmii_tx_dv=gmii_tx_dv0 ;
                    gmii_td   =gmii_td0    ;
               end
        3'b010: 
              begin
                   gmii_txc  =gmii_txc1   ;
                   gmii_tx_dv=gmii_tx_dv1 ;
                   gmii_td   =gmii_td1    ;
              end
        3'b001: 
                begin
                     gmii_txc  =gmii_txc2   ;
                     gmii_tx_dv=gmii_tx_dv2 ;
                     gmii_td   =gmii_td2    ;
                end
        default: begin
                     gmii_txc  =gmii_txc0   ;
                     gmii_tx_dv=gmii_tx_dv0 ;
                     gmii_td   =gmii_td0    ;
                end
    endcase
end
gmii_to_rgmii gmii_to_rgmii(
    .rst         (!rst_n), //复位信号
    //gmii  接口  去掉了gmii_error   
    .gmii_txc    (gmii_txc),
    .gmii_tx_dv  (gmii_tx_dv),
    .gmii_tx_err (1'b0),
    .gmii_td     (gmii_td),
     //rgmii 接口
    .rgmii_txc   (rgmii_txc   ),
    .rgmii_tx_ctl(rgmii_tx_ctl),
    .rgmii_td    (rgmii_td    )
    );
endmodule
