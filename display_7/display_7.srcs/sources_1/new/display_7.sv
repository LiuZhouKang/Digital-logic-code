`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/13 20:59:26
// Design Name: 
// Module Name: display_7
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


module display_7
    (
    input logic clk,
    output logic [6:0] display_out
    );
    logic [19:0] count = 0;
    logic [3:0] num = 0;
    always@(posedge clk)
    begin
        case(num)
        4'b0000: display_out <= 7'b1111110;
        4'b0001: display_out <= 7'b0110000;
        4'b0010: display_out <= 7'b1101101;
        4'b0011: display_out <= 7'b1111001;
        4'b0100: display_out <= 7'b0110011;
        4'b0101: display_out <= 7'b1011011;
        4'b0110: display_out <= 7'b1011111;
        4'b0111: display_out <= 7'b1110000;
        4'b1000: display_out <= 7'b1111111;
        4'b1001: display_out <= 7'b1110011;
        default: display_out <= 7'b0000000;
        endcase
        
        count <= count+1;
        if(count == 5)
        begin
            count <= 0;
            num <= num + 1;
            if(num == 9) num <= 0;
        end
    end   
endmodule
