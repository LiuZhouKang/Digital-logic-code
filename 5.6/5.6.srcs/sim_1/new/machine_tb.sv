`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/02 16:40:30
// Design Name: 
// Module Name: machine_tb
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


module machine_tb;
    logic clk, reset;
    logic [1:0] A;
    logic T1;
    logic [1:0] T2;
    
    //实例化售卖机
    machine m(.clk(clk), .reset(reset), .A(A), .T1(T1), .T2(T2));
    
    //产生时钟
    always
    begin
        clk = 0;
        #5;
        clk = 1;
        #5;
    end
    
    /* 这里延迟的设置十分的关键，我们的研制不可以太小否则的化有些变化会被跳过！！！ */
    initial
    begin
        reset = 1;
        A = 2'b00;
        #15;
        reset = 0;
        /*测试序列1*/
        A = 2'b00;
        #10;
        A = 2'b10;
        #10;
        A = 2'b00; //回到状态S0
        #10;
        /* 测试序列2 */
        A = 2'b00;
        #10;
        A = 2'b01;
        #10;
        A = 2'b10;
        #10;
        A = 2'b00; //回到状态S0
        #10;
        /* 测试序列3 */
        A = 2'b10;
        #10;
        A = 2'b10;
        #10;
        A = 2'b00; //回到状态S0
        #10;
        /* 测试序列4 */
        A = 2'b01;
        #10;
        A = 2'b10;
        #10;
        A = 2'b00; //回到状态S0
        #10;
        $finish;
    end

endmodule
