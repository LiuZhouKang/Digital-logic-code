`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/02 10:42:21
// Design Name: 
// Module Name: hello_led_tb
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

module hello_led_tb;
 reg key;
 wire led;
 hello_led uut(
 .key(key),
 .led(led)
 );
 initial
 begin
 key = 0;
 #100;
 key = 1;
 #100;
 key = 0;
 end
endmodule
