`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/10 16:58:53
// Design Name: 
// Module Name: led
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module led(
    input rst,
    input clk,
    output [3:0] led
    );
    
  reg [23:0] cnt_reg;
  reg [3:0]  light_reg;
 //计数器 
  always@(posedge clk)
  begin
        if(rst)
            cnt_reg<=0;
        else
            cnt_reg<=cnt_reg+1;
  end  
  always@(posedge clk)
  begin
        if(rst)
            light_reg<=4'b0001;
        else if(cnt_reg>0)
            begin
                if( light_reg==4'b1000)
                   light_reg<=4'b0001;
                 else
                    light_reg<= light_reg<<1;//计数器记数一次灯左移一位，移至最左且遇到计数器计数则复位状态，重复
            end
          
  end  
  assign led=light_reg;
endmodule
