`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/10/15 15:06:15
// Design Name: 
// Module Name: inv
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

module inv(clk, rst, out, in);
 
output reg [3:0] out;
input clk, rst, in;

initial out = 4'b0000;

always @(posedge clk) begin
        if(rst ==1'b1)
            out = 4'b0000;
        else begin
            out = out>>1;
            out[3]=in;
        end
    end
endmodule

    
