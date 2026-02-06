`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/18 17:07:49
// Design Name: 
// Module Name: clock_tb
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


module clock_tb();
    
    logic clk, reset;
    logic S5, S15;
    logic [10:0] display_out;
    
    clock clock(.clk(clk), .reset(reset), .S5(S5), .S15(S15), .display_out(display_out));
    
    always
    begin
        clk = 0;
        #1;
        clk = 1;
        #1;    
    end
    
    initial
    begin
        reset = 1;
        S5 = 0;
        S15 = 0;
        #2;
        reset = 0;
        S5 = 1;      
    end
endmodule
