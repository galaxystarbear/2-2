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
 
output reg [2:0] state;
output reg out;
input clk, rst, x;

initial state = 2'b000;

always @(posedge clk) begin
        if(rst ==1'b1)
            state = 3'b000;
        else begin
             state[2] <= x&state[1]&state[0];
             state[1] <= (state[1]&~state[0]) | (x&state[2]) | (x&~state[1]&state[0]);
             state[0] <= (x&~state[1]&~state[0]&~state[2]) | (~x&state[1]&~state[0]);
        end
        
        if(state==3'b100) out=1'b1;
        else out = 1'b0;
            
    end

endmodule

    
