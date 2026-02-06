`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/02 16:04:29
// Design Name: 
// Module Name: FSM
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


module FSM(
        input logic clk,reset,
        input logic TA, TB,
        output logic [1:0] LA, LB
    );
    typedef enum logic [1:0] {S0, S1, S2, S3} statetype;
    statetype state, nextstate;
    
    //状态转移
    always_ff @(posedge clk, posedge reset)
    begin
        if(reset) state <= S0;
        else state <= nextstate;
    end
    
    //次态方程 + 输出方程
    always_comb
        case(state)
            S0: begin
                LA = 2'b00;
                LB = 2'b10;
                if(TA == 1) nextstate = S0; 
                else        nextstate = S1;
                end
            S1: begin
                LA = 2'b01;
                LB = 2'b10;
                            nextstate = S2;
                end                    
            S2: begin
                LA = 2'b10;
                LB = 2'b00;
                if(TB == 1) nextstate = S2;
                else        nextstate = S3;
                end
            S3: begin
                LA = 2'b10;
                LB = 2'b01;
                         nextstate = S0;
                end
        endcase
endmodule
