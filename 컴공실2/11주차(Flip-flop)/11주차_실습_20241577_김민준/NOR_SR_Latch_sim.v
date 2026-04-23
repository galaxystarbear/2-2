`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/09/17 15:03:46
// Design Name: 
// Module Name: inv_tb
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

module inv_tb;
reg s, r, clk;
wire q, nq;


inv u_inv(
.s(s ),
.r(r ),
.clk(clk ),
.q(q ),
.nq(nq )
);
initial r= 1'b0;
initial s= 1'b0;
initial clk= 1'b0;
always clk= #20~clk;
always r= #10~r;
always s= #5~s;

endmodule
