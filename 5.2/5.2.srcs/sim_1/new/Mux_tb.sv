`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/02 14:50:31
// Design Name: 
// Module Name: Mux_tb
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


module Mux_tb();
    logic [1:0] S;
    logic [2:0] D0,D1,D2,D3,y;
    assign D0 = 3'b000;
    assign D1 = 3'b001;
    assign D2 = 3'b010;
    assign D3 = 3'b011;
    Mux M(.S(S), .D0(D0), .D1(D1), .D2(D2), .D3(D3), .y(y));
    initial
        begin
            S = 2'b00;
            #10;
            S = 2'b01;
            #10;
            S = 2'b10;
            #10;
            S = 2'b11;
            #10;
            $finish;
        end
endmodule
