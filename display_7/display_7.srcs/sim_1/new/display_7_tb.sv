`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/13 21:00:08
// Design Name: 
// Module Name: display_7_tb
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


module display_7_tb();
    logic clk;
    logic [6:0] display_out;
    
    display_7 display(.clk(clk), .display_out(display_out));
    always
    begin
        clk = 0;
        #5;
        clk = 1;
        #5;
    end
    

endmodule
