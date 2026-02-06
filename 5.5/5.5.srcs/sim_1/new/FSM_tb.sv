`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/02 16:04:52
// Design Name: 
// Module Name: FSM_tb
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


module FSM_tb;
    logic clk, reset;
    logic TA, TB;
    logic [1:0] LA, LB;
    
    //实例化FSM
    FSM F(.clk(clk), .reset(reset), .TA(TA), .TB(TB), .LA(LA), .LB(LB));
    
    //产生时钟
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
        TA = 0;
        #17;
        reset = 0;
        TA = 1;
        #6;
        TA = 0;
        #6;
        TA = 1;
        TB = 0;
        #6;
        TB = 1;
        #6;
        TB = 0;
        #6;
        TA = 0;
        TB = 0;
        #6;
        $finish;
    end
endmodule
