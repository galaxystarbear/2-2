`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/10/15 15:06:15
// Design Name: 
// Module Name: inv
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


module inv(
    input [3:0] A,
    output [15:0] B,
    output [3:0] E
    );
    decoder u4(.A(A[3:2]),.E(1),.B(E[3:0]));

    decoder u0(.A(A[1:0]),.E(E[0]),.B(B[3:0]));
    decoder u1(.A(A[1:0]),.E(E[1]),.B(B[7:4]));
    decoder u2(.A(A[1:0]),.E(E[2]),.B(B[11:8]));
    decoder u3(.A(A[1:0]),.E(E[3]),.B(B[15:12]));
    
endmodule

module decoder(
    input [1:0] A,
    input E,
    output [3:0] B
    );
    
   assign  B[0]= ~A[1]&~A[0]&E;
   assign  B[1]= ~A[1]&A[0]&E;
   assign  B[2]= A[1]&~A[0]&E;
   assign  B[3]= A[1]&A[0]&E;

endmodule
