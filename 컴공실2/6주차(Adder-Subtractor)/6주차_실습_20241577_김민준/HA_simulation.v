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
wire S;
wire C;

inv u_inv(
.a(aa ),
.b(bb ),
.S(S ),
.C(C )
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
