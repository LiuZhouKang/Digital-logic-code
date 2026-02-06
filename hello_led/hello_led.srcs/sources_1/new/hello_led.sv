`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/02 10:39:32
// Design Name: 
// Module Name: hello_led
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


module hello_led(
 input key,
 output reg led
 );
 
always @(key)
 begin
 if (key == 1)
 led = 1;
 else
 led = 0;
 end
endmodule