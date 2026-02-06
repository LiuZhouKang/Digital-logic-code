`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/09 16:40:43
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
    (input logic clk, reset,open1, open2,
     output logic led1, led2);
    logic [N-1:0] q;
    always_ff @(posedge clk, posedge reset)
        if(reset)
        begin
             q <= 0;
             led1 = 0;
             led2 = 0;
        end
        else      
        begin
            q <= q + 42;
            if(open1 == 1) led1 = q[N-1];
            else          led1 = 0;
            
            if(open2 == 1)
            begin
                if(led1 == 0) led2 = 1;
                else led2 = 0;
            end
            else led2 = 0;      
        end
endmodule