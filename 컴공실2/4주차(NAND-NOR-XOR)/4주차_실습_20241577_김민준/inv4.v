`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/09/17 15:55:46
// Design Name: 
// Module Name: aoi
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


module aoi(
    input a,b,c,d,
    output e,f,g
    );
    
    assign e=a&b;
    assign f=c&d;
    assign g=~(e|f);
endmodule
