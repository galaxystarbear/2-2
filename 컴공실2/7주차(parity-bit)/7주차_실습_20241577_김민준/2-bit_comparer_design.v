`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/09/20 15:17:13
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
    output e,f,g
    );
    
    assign e=(a&~c)|(b&~c&~d)|(a&b&~d);
    assign f=(a&b&c&d)|(~a&~b&~c&~d)|(a&~b&c&~d)|(~a&b&~c&d);
    assign g=(~a&c)|(~b&c&d)|(~a&~b&d);
endmodule
