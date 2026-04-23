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

reg FO;
reg aa;
reg bb;

wire A;
wire B;
wire C;
wire D;


inv u_inv(
.FO(FO ),
.a(aa ),
.b(bb ),
.A(A ),
.B(B ),
.C(C ),
.D(D )
);
initial aa=1'b0;
initial bb=1'b0;
initial FO=1'b0;

always FO=#40~FO;
always aa=#20~aa;
always bb=#10~bb;

initial begin
    #1000
    $finish;
end
endmodule
