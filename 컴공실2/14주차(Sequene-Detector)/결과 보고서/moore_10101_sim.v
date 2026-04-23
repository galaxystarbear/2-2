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

reg clk, rst, x;
wire [2:0] state;
wire out;

inv u_inv(
.x(x ),
.clk(clk ),
.rst(rst ),
.state(state ),
.out(out )
);
initial clk=1'b0;
initial rst=1'b0;

always clk = #30 ~clk;
initial begin
    x = 1'b1;      // 1
    #60 x = 1'b0;  // 0
    #60 x = 1'b1;  // 1
    #60 x = 1'b0;  // 0
    #60 x = 1'b1;  // 1
    #60 x = 1'b1;
end

always rst = #400 ~rst;

initial begin
    #1000
    $finish;
end
endmodule
