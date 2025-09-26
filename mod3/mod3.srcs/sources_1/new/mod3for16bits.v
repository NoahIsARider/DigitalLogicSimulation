`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/22 17:37:41
// Design Name: 
// Module Name: mod3for16bits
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


module mod3for16bits(
    input [15:0] a,
    output [1:0] dout
    );
    wire[1:0] t15_12,t11_8,t7_4,t3_0;
    mod3for4bits mod3for4bits_0(
        .din(a[3:0]),
        .dout(t3_0)
    );
    mod3for4bits mod3for4bits_1(
        .din(a[7:4]),
        .dout(t7_4)
    );
    mod3for4bits mod3for4bits_2(
        .din(a[11:8]),
        .dout(t11_8)
    );
    mod3for4bits mod3for4bits_3(
        .din(a[15:12]),
        .dout(t15_12)
    );
    
    wire[1:0] t15_8,t7_0;
    mod3for4bits mod3for4bits_4(
        .din({t15_12,t11_8}),
        .dout(t15_8)
    );
    mod3for4bits mod3for4bits_5(
        .din({t7_4,t3_0}),
        .dout(t7_0)
    );
    wire[1:0] t15_0;
    mod3for4bits mod3for4bits_6(
        .din({t15_8,t7_0}),
        .dout(dout)
    );
endmodule
