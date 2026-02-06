`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/02 11:18:51
// Design Name: 
// Module Name: priority_if_else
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


module priority_if_else(
    input logic [3:0] a,
    output logic [3:0] y
    );
    always_comb
        begin   
            if(a[0]) y = 4'b0001;
            else if(a[1]) y = 4'b0010;
            else if(a[2]) y = 4'b0100;
            else if(a[3]) y = 4'b1000;
            else y = 4'b0000;
        end
endmodule
