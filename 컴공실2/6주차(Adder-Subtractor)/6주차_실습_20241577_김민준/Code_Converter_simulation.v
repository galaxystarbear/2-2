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
reg cc;
reg dd;
wire e;
wire f;
wire g;
wire h;

inv u_inv(
.a(aa ),
.b(bb ),
.c(cc ),
.d(dd ),
.e(e ),
.f(f ),
.g(g ),
.h(h )
);
initial aa=1'b0;
initial bb=1'b0;
initial cc=1'b0;
initial dd=1'b0;

always aa=#160 ~aa;
always bb=#80 ~bb;
always cc=#40 ~cc;
always dd=#20 ~dd;

initial begin
    #1000
    $finish;
end
endmodule
