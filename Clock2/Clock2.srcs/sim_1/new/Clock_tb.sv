`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/16 17:22:59
// Design Name: 
// Module Name: Clock_tb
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


module Clock_tb();
    
    logic clk, reset;
    logic S5, S15;
    logic [3:0] en;
    logic [6:0] segment;
    
    Clock clock(.clk(clk), .reset(reset), .S5(S5), .S15(S15), .en(en), .segment(segment));
    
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
        S5 = 0;
        S15 = 0;
        #10;
        reset = 0;
        S5 = 1;      
    end
endmodule
