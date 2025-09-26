`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/22 16:24:00
// Design Name: 
// Module Name: mod3for4bit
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


module mod3for4bits(
    input [3:0] din,      
    output reg [1:0] dout 
);
always @(*) 
begin
    case(din)
        4'd0:  dout = 2'b00;   
        4'd1:  dout = 2'b01;  
        4'd2:  dout = 2'b10;  
        4'd3:  dout = 2'b00;  
        4'd4:  dout = 2'b01;  
        4'd5:  dout = 2'b10;  
        4'd6:  dout = 2'b00;  
        4'd7:  dout = 2'b01;  
        4'd8:  dout = 2'b10;  
        4'd9:  dout = 2'b00;  
        4'd10: dout = 2'b01;  
        4'd11: dout = 2'b10;  
        4'd12: dout = 2'b00;  
        4'd13: dout = 2'b01;  
        4'd14: dout = 2'b10;  
        4'd15: dout = 2'b00;  
    endcase
end
endmodule