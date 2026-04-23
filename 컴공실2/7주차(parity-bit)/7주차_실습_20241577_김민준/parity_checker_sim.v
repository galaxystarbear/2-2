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
reg pp;
wire pec;

inv u_inv(
.a(aa ),
.b(bb ),
.c(cc ),
.d(dd ),
.p(pp ),
.pec(pec )
);
initial aa=1'b0;
initial bb=1'b0;
initial cc=1'b0;
initial dd=1'b0;
initial pp=1'b0;

always aa=#10 ~aa;
always bb=#20 ~bb;
always cc=#40~cc;
always dd=#80~dd;
always pp=#160~pp;

initial begin
    #1000
    $finish;
end
endmodule
