`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/02 15:45:14
// Design Name: 
// Module Name: flopr_tb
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


module flopr_tb;

    logic clk, reset;
    logic [3:0] d;
    logic [3:0] q;
    //实例化触发器
    flopr ff(.clk(clk), .reset(reset), .d(d), .q(q));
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
        reset = 0;
        d = 4'b0001;
        #15;
        reset = 1;
        d= 4'b0001;
        #10;
        d =  4'b0010;
        #10;
        d = 4'b0011;
        #10;
        d = 4'b0100;
        #10;
        d = 4'b0101;
        #10;
        d = 4'b0110;
        #10;
        d = 4'b0111;
        #10;
        d = 4'b1000;
        #10;
        d = 4'b1001;
        #10;
        d = 4'b1010;
        #10;
        d = 4'b1011;
        #10;
        d = 4'b1100;
        #10;
        d = 4'b1101;
        #10;
        d = 4'b1111;
        #10;
        $finish;
    end
endmodule
