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

module inv(clk, rst, out);
 
output[3:0] out;
reg [3:0] out;
input clk, rst;

reg [3:0]temp;

always @(posedge clk)
    begin
        if(!rst) begin
            temp<=0;
            out<=0;
        end
        else
            
            if(temp==4'b1001) begin
                temp=0;
                out=0;  
            end
            else
                  temp = temp+1;
                   
            if(temp<=4)
                out=temp;
            else if(temp == 4'b0101)
                out = 4'b1011;
            else if(temp == 4'b0110)
                out = 4'b1100;
            else if(temp == 4'b0111)
                out = 4'b1101;
            else if(temp == 4'b1000)
                out = 4'b1110;
            else if(temp ==4'b1001)
                out = 4'b1111;
    end
endmodule
 
 

    
