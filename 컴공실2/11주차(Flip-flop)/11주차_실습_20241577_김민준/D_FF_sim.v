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
reg D, clk;
wire q, nq;


inv u_inv(
.D(D ),
.clk(clk ),
.q(q ),
.nq(nq )
);
initial D=1'b0;
initial clk= 1'b0;
always clk= #10~clk;
always D=#20~D;

endmodule
