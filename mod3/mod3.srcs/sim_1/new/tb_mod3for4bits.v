`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/22 16:27:40
// Design Name: 
// Module Name: tb_mod3for4bits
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


module tb_mod3for4bits();
    reg [3:0] din;
    wire[1:0] dout;
    mod3for4bits mod3for4bits_dut (
        .din(din),
        .dout(dout)
    );

    initial begin
        din=0;
        #10
        din=1;
        #10
        din=2;
        #10
        din=3;
        #10
        din=4;
        #10
        din=5;
        #10
        din=6;
        #10
        din=7;
        #10
        din=8;
        #10
        din=9;
        #10
        din=10;
        #10
        din=11;
        #10
        din=12;
        #10
        din=13;
        #10
        din=14;
        #10
        din=15;
        #10
        $finish;
    end
endmodule
