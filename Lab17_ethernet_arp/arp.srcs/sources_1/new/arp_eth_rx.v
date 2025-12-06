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
   // 2022.07.16     Ao Guohua     1.0          Original
   //                                                      
   // --------------------------------------------------------------------
   // --------------------------------------------------------------------
   //此模块为arp的接受的顶层模块
module arp_eth_rx   #(
            parameter BOARD_MAC_ADDR = 48'h00_11_22_33_44_55        ,  //目的的MAC地址
            parameter BOARD_IP_ADDR  = {8'd192, 8'd168, 8'd0, 8'd5}    //FPGA IP地址
     )
     (
            input          clk         ,
            input          rst         ,
            input          gmii_rx_dv  ,
            input  [ 7:0]  gmii_rd     ,
            output [96:0]  status      ,
            output [ 7:0]  fil_data    ,
            output         fil_data_vld 
    );
wire      crc_last      ;
wire      crc_err       ;
wire      rd_req        ;
wire      rd_data_busy  ;
wire      rd_ack        ;
eth_rx_crc  eth_rx_crc0(
        .clk         (clk       ),
        .rst         (rst       ),
        .gmii_rx_dv  (gmii_rx_dv),
        .gmii_rd     (gmii_rd   ),
        .crc_last    (crc_last  ),//输出一个高电平表示校验结束
        .crc_err     (crc_err   ) //用于判断校验是否正确
    );
arp_eth_rx_info  #( 
            .BOARD_MAC_ADDR (BOARD_MAC_ADDR) ,       //目的的MAC地址
            .BOARD_IP_ADDR (BOARD_IP_ADDR)         //FPGA IP地址
     )  arp_eth_rx_info
     (
         .clk             (clk             ),
         .rst             (rst             ),
         .crc_last        (crc_last        ),
         .crc_err         (crc_err         ),
         .gmii_rx_dv      (gmii_rx_dv      ), 
         .gmii_rd         (gmii_rd         ),
         .status          (status          ),//{err_flag,pkg_len}
         .rd_req          (rd_req          ),
         .data_buf_busy   (data_buf_busy   ),
         .rd_ack          (rd_ack          )
    );
arp_eth_rx_data arp_eth_rx_data(
        .clk             (clk          ),
        .rst             (rst          ),
        .gmii_rx_dv      (gmii_rx_dv   ),
        .gmii_rd         (gmii_rd      ),
        .rd_req          (rd_req       ),
        .rd_ack          (rd_ack       ),
        .status          (status       ),
        .data_buf_busy   (data_buf_busy),
        .fil_data        (fil_data     ),
        .fil_data_vld    (fil_data_vld )
    );
endmodule
