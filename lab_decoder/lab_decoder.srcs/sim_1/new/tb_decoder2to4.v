`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/15 18:11:57
// Design Name: 
// Module Name: tb_decoder2to4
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


module tb_decoder2to4();
    reg [1:0] din;
    wire[3:0] dout;
    decoder
    decoder2to4_dut (
        .din(din),
        .dout(dout)
    );
    
    initial begin
        din=2'b00;
        #10
        din=2'b01;
        #10
        din=2'b10;
        #10
        din=2'b11;
        #10
        $finish;
    end

endmodule
