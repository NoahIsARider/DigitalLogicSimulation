`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/15 18:06:39
// Design Name: 
// Module Name: decoder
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


module decoder(
    input [1:0] din,
    output reg[3:0] dout
    );
    always @(*)
    begin
        case({din})
        2'b00:dout=4'h1;
        2'b01:dout=4'h2;
        2'b10:dout=4'h4;
        2'b11:dout=4'h8;
        endcase
    end
endmodule
