`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/09 16:42:44
// Design Name: 
// Module Name: SV_tb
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


module SV_tb
    #(parameter N = 32)
    ();
    logic clk, reset, open1, open2, led1, led2;
    SV S(.clk(clk), .reset(reset), .open1(open1), .open2(open2), .led1(led1), .led2(led2));
    
    always
    begin
        clk = 0;
        #5;
        clk = 1;
        #5;
    end
    
    initial
    begin
        reset = 1;
        open1 = 0;
        open2 = 0;
        #5;
        reset = 0;
        open1 = 1;
        open2 = 1;
    end
    
endmodule
