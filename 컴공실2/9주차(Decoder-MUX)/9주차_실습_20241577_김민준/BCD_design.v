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
    input A, B, C, D,
    output e0,e1,e2,e3,e4,e5,e6,e7,e8,e9
    );
    assign e0=~A&~B&~C&~D;
    assign e1=~A&~B&~C&D;
    assign e2=~A&~B&C&~D;
    assign e3=~A&~B&C&D;
    assign e4=~A&B&~C&~D;
    assign e5=~A&B&~C&D;
    assign e6=~A&B&C&~D;
    assign e7=~A&B&C&D;
    assign e8=A&~B&~C&~D;
    assign e9=A&~B&~C&D;
  
    
endmodule
