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

reg aa;
reg bb;
wire c;
wire d;
wire e;
wire f;

inv u_inv(
.a(aa ),
.b(bb ),
.c(c ),
.d(d ),
.e(e ),
.f(f )
);
initial aa=1'b0;
initial bb=1'b0;

always aa=#20 ~aa;
always bb=#40 ~bb;

initial begin
    #1000
    $finish;
end
endmodule
