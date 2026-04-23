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
reg [3:0] A, B;
reg Cin;

wire [3:0] S;
wire [4:1] C;
wire [3:0] fin;
wire Cout;


inv u_inv(
.A(A ),
.B(B ),
.Cin(Cin ),
.Cout(Cout ),
.S(S ),
.C(C ),
.fin(fin )
);
initial A=1'b0;
initial B=1'b0;
initial Cin=1'b0;


always Cin=#2.5~Cin;
always A[0]=#80~A[0];
always A[1]=#160~A[1];
always A[2]=#320~A[2];
always A[3]=#640~A[3];
always B[0]=#5~B[0];
always B[1]=#10~B[1];
always B[2]=#20~B[2];
always B[3]=#40~B[3];

initial begin
    #1000
    $finish;
end
endmodule
