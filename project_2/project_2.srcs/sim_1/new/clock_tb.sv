`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/18 21:44:22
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
    logic clk,reset,seth, setm, sets;
    logic S0, S1, S2, S3, S4;
    logic led;
    logic [10:0] display_out;
    
    clock c(.clk(clk), .reset(reset), .seth(seth), .setm(setm), .sets(sets), .S0(S0), .S1(S1), .S2(S2), .S3(S3), .S4(S4), .led(led), .display_out(display_out));
    always
    begin
        clk = 0;
        #0.00000001;
        clk = 1;
        #0.00000001;
    end
    
    initial
    begin
        reset = 1;
        S0 = 0;
        S1 = 0;
        S2 = 0;
        S3 = 0;
        S4 = 0;
        seth = 0;
        setm = 0;
        sets = 0;
        #1;
        reset = 0;
        //模块S1
        S1 = 1;
        seth = 0;
        setm = 1;
        sets = 1;
        #1;
        seth = 0;
        setm = 0;
        sets = 0;
        //开始运行
        S3 = 1;
        
        
    end
    
    
    
    
endmodule
