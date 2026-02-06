`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/06 15:07:02
// Design Name: 
// Module Name: ALU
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


module ALU
    #(parameter width = 32)
(
        input logic [width-1:0] A,B,
        input logic [1:0] ALUControl,
        output logic [width-1:0] Result,
        output logic [1:0] V,C,N,Z,
        output logic [3:0] ALUFlags 
);
    logic mid1, mid2, mid3, cout;
    logic [width-1:0] sum;
    logic n1, n2;
    always_comb
    begin
        mid1 = A | B;
        
        mid2 = A & B;
        
        if(ALUControl[0] == 1'b1)
        begin
            mid3 = ~B;
        end
        else if(ALUControl[0] == 1'b0)
        begin
            mid3 = B;
        end
        {cout, sum} = A + mid3 + ALUControl[0];
        
        if(ALUControl == 2'b00) Result = sum;
        else if(ALUControl == 2'b01) Result = sum;
        else if(ALUControl == 2'b10) Result = mid2;
        else if(ALUControl == 2'b11) Result = mid1;
        
        n1 = ALUControl[0] ^ A[width-1] ^ B[width-1];
        n2 = A[width-1] ^ sum[width-1];
        
        V = n1&n2&ALUControl[1];
        C = ALUControl[1] & cout;
        
        N = Result[width-1];
        Z = &(~Result);
        
        ALUFlags = {N,Z,C,V};
    end
endmodule
