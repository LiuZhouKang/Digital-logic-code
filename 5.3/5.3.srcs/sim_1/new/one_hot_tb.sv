`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/02 15:29:31
// Design Name: 
// Module Name: one_hot_tb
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
module one_hot_tb;
    logic [1:0] A;
    logic [3:0] y;
    one_hot one(.A(A), .y(y));
    initial
    begin
        A = 2'b00;
        #10;
        A = 2'b01;
        #10;
        A = 2'b10;
        #10;
        A = 2'b11;
        #10;
        $finish;
    end
endmodule
