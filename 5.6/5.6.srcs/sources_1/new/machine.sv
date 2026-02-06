`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/02 16:40:11
// Design Name: 
// Module Name: machine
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


module machine(
        input logic clk, reset,
        input logic [1:0] A,
        output logic T1,
        output logic [1:0] T2
    );
    typedef enum logic [3:0] {S0,S1,S2,S3,S4,S5,S6,S7,S8} statetype;
    statetype [3:0] state, nextstate;
    
    //状态更新
    always_ff @(posedge clk, posedge reset)
    if(reset) state <= S0;
    else    state = nextstate;
    
    //次态方程
    always_comb
        case(state)
        S0: begin
                if(A == 2'b00) nextstate = S1;
                else if(A == 2'b01) nextstate = S2;
                else if(A == 2'b10) nextstate = S4;
                else                nextstate = S0;//这个是非法输入处理
            end
        S1: begin
                if(A == 2'b00) nextstate = S2;
                else if(A == 2'b01) nextstate = S3;
                else if(A == 2'b10) nextstate = S5;
                else                nextstate = S1;//这个是非法输入处理
            end
        S2: begin
                if(A == 2'b00) nextstate = S3;
                else if(A == 2'b01) nextstate = S4;
                else if(A == 2'b10) nextstate = S6;
                else                nextstate = S2;//这个是非法输入处理
            end
        S3: begin
                if(A == 2'b00) nextstate = S4;
                else if(A == 2'b01) nextstate = S5;
                else if(A == 2'b10) nextstate = S7;
                else                nextstate = S3;//这个是非法输入处理
            end
        S4: begin
                if(A == 2'b00) nextstate = S5;
                else if(A == 2'b01) nextstate = S6;
                else if(A == 2'b10) nextstate = S8;
                else                nextstate = S4;//这个是非法输入处理
            end
        S5: nextstate = S0;
        S6: nextstate = S0;
        S7: nextstate = S0;
        S8: nextstate = S0;
        endcase
    //输出方程
    always_comb
    begin
        if(state == S0)
        begin
            T1 = 0;
            T2 = 2'b00;
        end
        else if(state == S1)
        begin
            T1 = 0;
            T2 = 2'b00;
        end
        else if(state == S2)
        begin
            T1 = 0;
            T2 = 2'b00;
        end
        else if(state == S3)
        begin
            T1 = 0;
            T2 = 2'b00;
        end
        else if(state == S4)
        begin
            T1 = 0;
            T2 = 2'b00;
        end
        else if(state == S5)
        begin
            T1 = 1;
            T2 = 2'b00;
        end
        else if(state == S6)
        begin
            T1 = 1;
            T2 = 2'b01;
        end
        else if(state == S7)
        begin
            T1 = 1;
            T2 = 2'b10;
        end
        else if(state == S8)
        begin
            T1 = 1;
            T2 = 2'b11;
        end
    end
endmodule
