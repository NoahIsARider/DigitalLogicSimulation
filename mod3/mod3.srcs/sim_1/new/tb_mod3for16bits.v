`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/22 17:38:15
// Design Name: 
// Module Name: tb_mod3for16bits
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


module tb_mod3for16bits();
    reg[15:0] din;
    wire[1:0] dout;
    mod3for16bits mod3for16bits_dut(
        .a(din),
        .dout(dout)
    );
    initial begin
        din=16'd0;
        #10
        din = 16'd1;
        #10
        din = 16'd2;
        #10
        din = 16'd3;
        #10
        din = 16'd1000;
        #10
        din = 16'd1001;
        #10
        din = 16'd1002;
        #10
        $finish;
    end
endmodule
