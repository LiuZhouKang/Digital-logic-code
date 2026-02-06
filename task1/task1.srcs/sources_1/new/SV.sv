`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/09 11:19:02
// Design Name: 
// Module Name: SV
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


module SV
    #(parameter N = 32)
    (input logic clk, reset, open,
     output logic led);
    logic [N-1:0] q;
    always_ff @(posedge clk, posedge reset)
        if(reset)
        begin
             q <= 0;
             led = 0;
        end
        else      
        begin
            q <= q + 42;
            if(open == 0) led = 0;
            else          led = q[N-1];
        end
endmodule
