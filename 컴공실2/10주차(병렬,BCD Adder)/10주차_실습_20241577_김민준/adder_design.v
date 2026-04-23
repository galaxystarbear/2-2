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
        input Cin,
        output [4:1] C,
        output [3:0] S
        );
        
        assign S[0]=A[0]^B[0]^Cin;
        assign C[1]=(A[0]&B[0])|((A[0]^B[0])&Cin);
                
        assign S[1]=A[1]^B[1]^C[1];
        assign C[2]=(A[1]&B[1])|((A[1]^B[1])&C[1]);
                
        assign S[2]=A[2]^B[2]^C[2];
        assign C[3]=(A[2]&B[2])|((A[2]^B[2])&C[2]);
        
        assign S[3]=A[3]^B[3]^C[3];
        assign C[4]=(A[3]&B[3])|((A[3]^B[3])&C[3]);
        
    
        
        
endmodule
 
 

    
