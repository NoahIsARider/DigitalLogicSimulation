`timescale 1ns / 1ps

module lab3(
    input clk,
    input [15:0] sw,
    output [6:0] seg,
    output dp,
    output reg [3:0] an
);

reg [16:0] counter;
always @(posedge clk) begin
    counter <= counter + 1;
end

reg [1:0] scan;
always @(posedge counter[16]) begin
    scan <= scan + 1;
end

reg [3:0] selected_data;
always @(*) begin
    case(scan)
        2'b00: selected_data = sw[15:12]; 
        2'b01: selected_data = sw[11:8];
        2'b10: selected_data = sw[7:4];
        2'b11: selected_data = sw[3:0]; 
    endcase
end

always @(*) begin
    case(scan)
        2'b00: an = 4'b0111; 
        2'b01: an = 4'b1011;
        2'b10: an = 4'b1101;
        2'b11: an = 4'b1110;  
    endcase
end

seg7LED u_seg7 (
    .sw(selected_data),
    .seg(seg)
);

assign dp = 1'b1;

endmodule