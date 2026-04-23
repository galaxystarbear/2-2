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

module inv(clk, rst, out);
 
output[3:0] out;
reg [3:0] out;
input clk, rst;

always @(posedge clk)
    begin
        if(!rst)
            out<=0;
        else
            out <= out +1;
            if(out == 4'b1001)
                out <=0;
    end
endmodule
 
 

    
