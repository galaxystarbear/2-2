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

reg clk, rst,in;
wire [3:0] out;

inv u_inv(
.clk(clk ),
.rst(rst ),
.in(in ),
.out(out )
);
initial clk=1'b0;
initial in=1'b1;
initial rst=1'b0;

always clk = #1 ~clk;
always in = #10 ~in;
always rst= #40 ~rst;

initial begin
    #1000
    $finish;
end
endmodule
