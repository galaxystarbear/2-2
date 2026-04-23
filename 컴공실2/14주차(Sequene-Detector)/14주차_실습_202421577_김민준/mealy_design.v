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

module inv(clk, rst, state, x, out);
 
output reg [1:0] state;
output out;
input clk, rst, x;

initial state = 2'b00;

always @(posedge clk) begin
        if(rst ==1'b1)
            state = 2'b00;
        else begin
             state[1] <= (state[1]&~state[0]) | (x&~state[1]&state[0]);
             state[0] <= (~x&state[1]&~state[0]) | (x&~state[1]&~state[0]) | (x&state[1]&state[0]);
        end
        

            
    end
assign out=x&state[0]&state[1];

endmodule

    
