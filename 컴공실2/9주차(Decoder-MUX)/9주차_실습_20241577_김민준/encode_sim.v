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

wire E1;
wire E2;


inv u_inv(
.A(AA ),
.B(BB ),
.C(CC ),
.D(DD ),
.E1(E1 ),
.E2(E2 )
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
