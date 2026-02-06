`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/02 11:56:01
// Design Name: 
// Module Name: Mux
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


module Mux
    #(parameter width = 2)
    (
    input logic [width - 1:0] S,
    input logic [2:0] D0, D1, D2, D3,
    output logic [2:0] y
    );
    
    always_comb
        begin
            case(S)
                2'b00: y = D0;
                2'b01: y = D1;
                2'b10: y = D2;
                2'b11: y = D3;
            endcase
        end
endmodule
