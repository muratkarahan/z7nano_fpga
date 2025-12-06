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
module arp_eth_cal_data  #(
            parameter BOARD_MAC_ADDR = 48'h00_11_22_33_44_55 ,       //目的的MAC地址
            parameter BOARD_IP_ADDR = {8'd192, 8'd168, 8'd0, 8'd5}  //FPGA IP地址
     )(
        input             clk           ,
        input             rst           ,
        input     [96:0]  status        ,
        input             fil_data_vld  ,
        input      [7:0]  fil_data      ,
        output reg        po_data_vld   ,
        output reg [7:0]  po_data  
    );
wire [47:0] pc_mac_addr     ;
wire [31:0] pc_ip_addr      ;
reg [15:0]  data_cnt        ;
wire        frame_flag      ;
assign {pc_mac_addr,pc_ip_addr}=status[79:0];
//**************data_cnt*****************
always@(posedge clk )begin
  if(rst)                         
        data_cnt<='d0;                      
  else if(fil_data_vld)                             
         data_cnt<=data_cnt+1'b1;
  else  data_cnt<='d0;                             
end
//***************frame_flag**************************
assign frame_flag=fil_data_vld&&data_cnt<=72-1-4;//去掉ARP包的CRC32
//****************po_data***********************
always@(posedge clk )begin
  if(rst)                         
        po_data<='d0;                      
  else  if(frame_flag)begin
       case (data_cnt)
                 0,1,2,3,4,5,6 :  po_data<=8'h55;
                             7 :  po_data<=8'hd5;
                             8 :  po_data<=pc_mac_addr[47:40]; //发送者的mac地址
                             9 :  po_data<=pc_mac_addr[39:32]; 
                             10 : po_data<=pc_mac_addr[31:24]; 
                             11 : po_data<=pc_mac_addr[23:16]; 
                             12 : po_data<=pc_mac_addr[15:8] ; 
                             13 : po_data<=pc_mac_addr[7:0]  ; 
                            14 : po_data<=BOARD_MAC_ADDR[47:40]; 
                            15 : po_data<=BOARD_MAC_ADDR[39:32]; 
                            16 : po_data<=BOARD_MAC_ADDR[31:24]; 
                            17 : po_data<=BOARD_MAC_ADDR[23:16]; 
                            18 : po_data<=BOARD_MAC_ADDR[15:8]; 
                            19 : po_data<=BOARD_MAC_ADDR[7:0];  

                            20 : po_data<=8'h08;  //协议类型为ARP
                            21 : po_data<=8'h06;

                            22:  po_data<=8'h00;  //硬件类型为以太网  
                            23:  po_data<=8'h01; 

                            24:  po_data<=8'h08;  //网络层协议类型为ip4
                            25:  po_data<=8'h00; 

                            26:  po_data<=8'h06; //硬件地址长度(以字节为单位) 
                            27:  po_data<=8'h04; //网络层地址长度(以字节为单位)

                            28:  po_data<=8'h00; //ox0002 ARP应答
                            29:  po_data<=8'h02;

                            30 : po_data<=BOARD_MAC_ADDR[47:40];//发送者的mac地址
                            31 : po_data<=BOARD_MAC_ADDR[39:32];
                            32 : po_data<=BOARD_MAC_ADDR[31:24];
                            33 : po_data<=BOARD_MAC_ADDR[23:16];
                            34 : po_data<=BOARD_MAC_ADDR[15:8] ; 
                            35 : po_data<=BOARD_MAC_ADDR[7:0]  ; 

                            36 : po_data<=BOARD_IP_ADDR[31:24]; //发送者的ip地址
                            37 : po_data<=BOARD_IP_ADDR[23:16];
                            38 : po_data<=BOARD_IP_ADDR[15:8];
                            39 : po_data<=BOARD_IP_ADDR[7:0];

                            40 : po_data<=pc_mac_addr[47:40];//发送者的mac地址
                            41 : po_data<=pc_mac_addr[39:32];
                            42 : po_data<=pc_mac_addr[31:24];
                            43 : po_data<=pc_mac_addr[23:16];
                            44 : po_data<=pc_mac_addr[15:8] ; 
                            45 : po_data<=pc_mac_addr[7:0]  ; 

                            46 : po_data<=pc_ip_addr[31:24]; //发送者的ip地址
                            47 : po_data<=pc_ip_addr[23:16];
                            48 : po_data<=pc_ip_addr[15:8];
                            49 : po_data<=pc_ip_addr[7:0];

        default:  po_data<='d0;   
       endcase   
  end
  else 
      po_data<='d0;                                                 
end
//*****************************************
always@(posedge clk )begin
  if(rst)                         
        po_data_vld<='d0;                      
  else                               
        po_data_vld<=frame_flag;                      
end

endmodule
