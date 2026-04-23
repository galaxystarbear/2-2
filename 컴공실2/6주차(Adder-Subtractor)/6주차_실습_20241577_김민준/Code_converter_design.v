`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/10/01 15:03:48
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
    input a,b,c,d,
    output e,f,g,h
    );
    assign e=a|(b&d)|(b&c);
    assign f=a|(b&c)|(b&~d);
    assign g=a|(~a&~b&c)|(b&~c&d);
    assign h=d;
endmodule
