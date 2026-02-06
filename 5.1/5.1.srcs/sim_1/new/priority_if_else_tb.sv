`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/02 11:24:57
// Design Name: 
// Module Name: priority_if_else_tb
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


module priority_if_else_tb;
    logic [3:0] a;
    logic [3:0] y;
    priority_if_else Priority(.a(a), .y(y));
    initial
        begin
            a = 4'b0000;
            #10;
            a = 4'b0001;
            #10;
            a = 4'b0010;
            #10;
            a = 4'b0011;
            #10;
            a = 4'b0100;
            #10;
            a = 4'b0101;
            #10;
            a = 4'b0110;
            #10;
            a = 4'b0111;
            #10;
            a = 4'b1000;
            #10;
            a = 4'b1001;
            #10;
            a = 4'b1010;
            #10;
            a = 4'b1011;
            #10;
            a = 4'b1100;
            #10;
            a = 4'b1101;
            #10;
            a = 4'b1110;
            #10;
            a = 4'b1111;
            $finish;      
        end
endmodule
