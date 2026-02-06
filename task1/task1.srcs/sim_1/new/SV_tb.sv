`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/09 11:19:26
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
    logic clk, reset, open, led;
    SV S(.clk(clk), .reset(reset), .open(open), .led(led));
    
    //周期为10ns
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
        open = 0;
        #5;
        open = 1;
        reset = 0;
    end
endmodule
