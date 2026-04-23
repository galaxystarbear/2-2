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
        input a,b,FO,
        output A, B, C, D
        );
        assign A=FO&~a&~b;
        assign B=FO&a&~b;
        assign C=FO&~a&b;
        assign D=FO&a&b;
endmodule
 
 

    
