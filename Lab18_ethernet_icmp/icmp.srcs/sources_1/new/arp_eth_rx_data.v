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
   // Major Functions:  ARP data is accepted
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
   // 用于接受ARP协议的数据然后再输出
module arp_eth_rx_data(
        input         clk          ,
        input         rst          ,
        input         gmii_rx_dv   ,
        input [7:0]   gmii_rd      ,
        input         rd_req       ,
        output        rd_ack       ,
        input  [96:0] status       ,
        output        data_buf_busy     ,
        output [7:0]  fil_data     ,
        output        fil_data_vld      
    );
localparam ARBIT = 2'b01;
localparam READ  = 2'b10;
reg [1:0]  state;
reg [15:0] data_cnt;
reg        rd_en   ;
wire       end_data_cnt;
wire       err_flag;
wire [15:0]pkg_len;

assign {err_flag,pkg_len}=status[96:80];
assign data_buf_busy=state==READ;
assign fil_data_vld=err_flag?1'b0:rd_en;
//finite state machine
//*****************************************
always@(posedge clk or posedge rst)begin
  if(rst)                         
        state<=ARBIT;                      
  else case (state)
        ARBIT:begin
               if(rd_ack)
                  state<=READ;
               else 
                  state<=ARBIT;
        end
        READ:begin
                 if(end_data_cnt)
                     state<=ARBIT;
                 else 
                     state<=READ;
        end 
    default: state<=ARBIT;  
  endcase                                                       
end
assign rd_ack=state==ARBIT&&rd_req;
//fifo存储数据
fifo_data fifo_data0(
  .clk(clk),          // input wire clk
  .srst(rst),      // input wire srst
  .din(gmii_rd),      // input wire [7 : 0] din
  .wr_en(gmii_rx_dv), // input wire wr_en
  .rd_en(rd_en),      // input wire rd_en
  .dout(fil_data),    // output wire [7 : 0] dout
  .full(full),        // output wire full
  .empty(empty)       // output wire empty
);
//****************rd_en*************************
always@(posedge clk or posedge rst)begin
  if(rst)                         
        rd_en<='d0;                      
  else  if(rd_ack)                              
            rd_en<=1'b1;
  else  if(end_data_cnt) 
            rd_en<='d0;                       
end
//***************data_cnt********************
always@(posedge clk or posedge rst)begin
  if(rst)                         
        data_cnt<='d0;                      
  else if(rd_en)begin
           if(end_data_cnt)
                data_cnt<='d0; 
            else 
                data_cnt<=data_cnt+1'b1;
  end                               
  else 
        data_cnt<='d0;                          
end
assign end_data_cnt=data_cnt==pkg_len-1;
endmodule
