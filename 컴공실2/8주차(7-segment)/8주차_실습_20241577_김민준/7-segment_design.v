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
    input a,b,c,d,
    output A,B,C,D,E,F,G,DP,
    output digit
    );
    assign A=(~b&~d)|(b&c)|(~a&b&d)|(a&~b&~c)|(~a&c)|(a&~c&~d);
    assign B=(~b&~d)|(~a&~b)|(~a&~c&~d)|(~a&c&d)|(a&~c&d);
    assign C=(~a&b)|(a&~b)|(~a&~c)|(~a&d)|(~c&d);
    assign D=(~a&~b&~d)|(~b&c&d)|(b&~c&d)|(b&c&~d)|(a&~c&~d);
    assign E=(~b&~d)|(a&b)|(c&~d)|(a&c);
    assign F=(a&~b)|(~c&~d)|(~a&b&~c)|(b&~d)|(a&c);
    assign G=(a&~b)|(c&~d)|(~b&c)|(a&d)|(~a&b&~c);
    assign DP=1;
    assign digit=1;
    
endmodule
