`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/02 15:44:48
// Design Name: 
// Module Name: flopr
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


module flopr(
    input logic clk, reset,
    input logic [3:0] d,
    output logic [3:0]q
    );
    always_ff @(posedge clk, negedge reset)
        if(!reset) q <= 4'b0000;
        else q <= d;
endmodule
