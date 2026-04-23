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
        input [3:0] A,B, 
        input bin,
        output [4:1] b,
        output [3:0] S
        );
        
        assign S[0] = A[0] ^ B[0] ^ bin;
        assign b[1] = ((~A[0]) & B[0]) | ((~A[0]) & bin) | (B[0] & bin);
    
        assign S[1] = A[1] ^ B[1] ^ b[1];
        assign b[2] = ((~A[1]) & B[1]) | ((~A[1]) & b[1]) | (B[1] & b[1]);
    
        assign S[2] = A[2] ^ B[2] ^ b[2];
        assign b[3] = ((~A[2]) & B[2]) | ((~A[2]) & b[2]) | (B[2] & b[2]);
    
        assign S[3] = A[3] ^ B[3] ^ b[3];
        assign b[4] = ((~A[3]) & B[3]) | ((~A[3]) & b[3]) | (B[3] & b[3]);
        
    
        
        
endmodule
 
 

    
