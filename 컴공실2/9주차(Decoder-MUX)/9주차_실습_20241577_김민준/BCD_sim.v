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

reg AA;
reg BB;
reg CC;
reg DD;

wire e0;
wire e1;
wire e2;
wire e3;
wire e4;
wire e5;
wire e6;
wire e7;
wire e8;
wire e9;


inv u_inv(
.A(AA ),
.B(BB ),
.C(CC ),
.D(DD ),
.e0(e0 ),
.e1(e1 ),
.e2(e2 ),
.e3(e3 ),
.e4(e4 ),
.e5(e5 ),
.e6(e6 ),
.e7(e7 ),
.e8(e8 ),
.e9(e9 )
);
initial AA=1'b0;
initial BB=1'b0;
initial CC=1'b0;
initial DD=1'b0;


always AA=#80 ~AA;
always BB=#40 ~BB;
always CC=#20 ~CC;
always DD=#10 ~DD;

initial begin
    #1000
    $finish;
end
endmodule
