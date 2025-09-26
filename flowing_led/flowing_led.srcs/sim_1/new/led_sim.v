`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/10 17:01:02
// Design Name: 
// Module Name: led_sim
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


 
module led_sim(
 
    );
  
    reg cnt_reg;
    reg clk,rst;
    wire [3:0] led;
    led u1( rst,clk,led);
    //产生时钟 50ns翻转一次，T=100ns
    initial begin
     clk=1;
     forever #50 clk=~clk;
    end
    
     initial begin
     rst=1;
     #500 rst=0; 
     #500 rst=1;
      rst=0;
     end
 
endmodule
