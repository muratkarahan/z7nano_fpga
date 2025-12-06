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
module arp_eth_rx_info  
    #( parameter BOARD_MAC_ADDR = 48'h00_11_22_33_44_55 ,       //目的的MAC地址
       parameter BOARD_IP_ADDR = {8'd192, 8'd168, 8'd0, 8'd5}  //FPGA IP地址
     )
     (
         input       clk          ,
         input       rst          ,
         input       crc_last     ,
         input       crc_err      ,
         input       gmii_rx_dv   , 
         input [7:0] gmii_rd      ,
         output[96:0]status       ,//{err_flag,pkg_len}
         output      rd_req       ,
         input       data_buf_busy  ,
         input       rd_ack  
    );
reg          gmii_rx_dv_d;
reg [47:0]   dst_mac_addr;
reg [31:0]   dst_ip_addr ;
reg [15:0]   protocol    ;//以太网的协议类型
reg [15:0]   arp_type    ;
reg          pkg_err     ;//这包数据mac地址、ip地址是否正确，这一帧数据是否为arp协议
reg [15:0]   data_cnt    ;
reg [15:0]   pkg_len     ;//包含签到码、SFD、crc32校验码
reg [47:0]   pc_mac_addr ;
reg [31:0]   pc_ip_addr  ;
wire[96:0]   din         ;
wire         err_flag    ;  
wire         empty       ;
wire         full        ;
//************data_cnt***********
always@(posedge clk or posedge rst)begin
  if(rst)                         
        data_cnt<='d0;                      
  else if(gmii_rx_dv)                              
        data_cnt<=data_cnt+1'b1;
  else   data_cnt<='d0;                       
end
//************gmii_rx_dv_d****************
always@(posedge clk or posedge rst)begin
  if(rst)                         
        gmii_rx_dv_d<='d0;                      
  else                               
        gmii_rx_dv_d<=gmii_rx_dv;                      
end 
//************pkg_len****************
always@(posedge clk or posedge rst)begin
  if(rst)    
      pkg_len<='d0;
  else if (gmii_rx_dv==1'b0&&gmii_rx_dv_d==1'b1) 
            pkg_len<=data_cnt;
  else   pkg_len<=pkg_len; 
end
//***************ptotocal********************
always@(posedge clk or posedge rst)begin
  if(rst)                         
        protocol<='d0;                      
  else if(data_cnt>=20&&data_cnt<=21)                              
        protocol<={protocol[7:0],gmii_rd};
  else 
        protocol<=protocol;                      
end
//***************arp_type**************************
always@(posedge clk or posedge rst)begin
  if(rst)                         
        arp_type<='d0;                      
  else if(data_cnt>=28&&data_cnt<=29)                              
        arp_type<={arp_type[7:0],gmii_rd}; 
  else 
        arp_type<=arp_type;                                  
end
//dst_mac_addr
always @(posedge clk or posedge rst) begin
    if(rst)
       dst_mac_addr<='d0;
    else if(data_cnt>=8&&data_cnt<=13) 
            dst_mac_addr<={dst_mac_addr[39:0],gmii_rd};
    else dst_mac_addr<= dst_mac_addr;
end
//dst_ip_addr
always @(posedge clk or posedge rst) begin
    if(rst)
        dst_ip_addr<='d0;
    else if(data_cnt>=46&&data_cnt<=49)
                dst_ip_addr<={dst_ip_addr[23:0],gmii_rd};
    else  dst_ip_addr<=dst_ip_addr;
end

//pkg_err
always @(posedge clk  or posedge rst) begin
   if(rst)
        pkg_err<=1'b0;
   else if(gmii_rx_dv==1'b0&&gmii_rx_dv_d==1'b1)begin
                 if((dst_mac_addr==BOARD_MAC_ADDR||dst_mac_addr==48'hff_ff_ff_ff_ff_ff) 
                    &&(dst_ip_addr==BOARD_IP_ADDR)&&(protocol==16'h0806))
                     pkg_err<=1'b0;
                 else 
                     pkg_err<=1'b1;    //帧信号不对产生错误信号 
   end
   else pkg_err<=pkg_err;
end
//****************err_flag*************************
assign err_flag=crc_err|pkg_err;
//**************pc_mac_addr***************************
always@(posedge clk or posedge rst)begin
  if(rst)                           
        pc_mac_addr<='d0;                       
  else if(data_cnt>=30&&data_cnt<=35)begin                     
            pc_mac_addr<={pc_mac_addr[39:0],gmii_rd};                      
   end                                 
  else  begin                          
            pc_mac_addr<=pc_mac_addr;                      
  end                                  
end
//**************pc_ip_addr***************************
always@(posedge clk or posedge rst)begin
  if(rst)                           
        pc_ip_addr<='d0;                       
  else if(data_cnt>=36&&data_cnt<=39)begin                     
            pc_ip_addr<={pc_ip_addr[23:0],gmii_rd};                      
   end                                 
  else  begin                          
            pc_ip_addr<=pc_ip_addr;                      
  end                                  
end
assign din={err_flag,pkg_len,pc_mac_addr,pc_ip_addr};
fifo_arp_info fifo_arp_info (
  .clk(clk),      // input wire clk
  .srst(rst),    // input wire srst
  .din(din),      // input wire [0 : 0] din
  .wr_en(crc_last),  // input wire wr_en
  .rd_en(rd_ack),  // input wire rd_en
  .dout(status),    // output wire [0 : 0] dout
  .full(full),    // output wire full
  .empty(empty)  // output wire empty
);
assign rd_req=data_buf_busy==1'b0&&empty==1'b0;//只要fifo不为空且读数据空闲
endmodule
