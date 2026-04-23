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

wire D1;
wire D2;
wire D3;
wire D4;


inv u_inv(
.A(AA ),
.B(BB ),
.D1(D1 ),
.D2(D2 ),
.D3(D3 ),
.D4(D4 )
);
initial AA=1'b0;
initial BB=1'b0;


always AA=#20 ~AA;
always BB=#10 ~BB;

initial begin
    #1000
    $finish;
end
endmodule
