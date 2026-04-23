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

module inv(clk, rst, mode, out, display, digit);
 
output reg [3:0] out;
output reg [6:0] display;
output digit;
input clk, rst, mode;

initial out = 4'b1000;
initial display = 7'b0111110;
initial out = 1'b1;
assign digit = 1'b1;

always @(posedge clk) begin
        if(rst ==1'b1)
            out = 4'b0000;
        else begin
             if(mode==0) begin
                display = 7'b0111110;
                out<=out+1;
            end
            else begin
                display = 7'b0111101;
                out <= out-1;
            end
        end
            
    end
endmodule

    
