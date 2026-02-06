`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/16 10:09:52
// Design Name: 
// Module Name: clock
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

module Clock
(
    input logic clk, reset,
    input logic S5, S15,
    output logic [3:0] en,
    output logic [6:0] segment
);
    parameter TMS = 50000;
    logic [3:0] h1, h2, m1, m2, s1, s2;
    logic [3:0] num1, num2, num3, num4;
        
    logic [17:0] count = 0; //用来刷新的，使得4个数字的时间差极小从而使得我们人眼相当于同时看到
    logic [3:0] num = 0;//存储我想要显示的那个数字
    logic [2:0] show = 1;

    always@(posedge clk)
    begin
        case(num)
        4'b0000: segment <= 7'b0000001;
        4'b0001: segment <= 7'b1001111;
        4'b0010: segment <= 7'b0010010;
        4'b0011: segment <= 7'b0000110;
        4'b0100: segment <= 7'b1001100;
        4'b0101: segment <= 7'b0100100;
        4'b0110: segment <= 7'b0100000;
        4'b0111: segment <= 7'b0001111;
        4'b1000: segment <= 7'b0000000;
        4'b1001: segment <= 7'b0000100;
        default: segment <= 7'b0000001;
        endcase
        
        case(show)
        3'b001:
        begin
            en <= 4'b0111;
            num <= num1;
        end
        3'b010:
        begin
            en <= 4'b1011;
            num <= num2;
        end
        3'b011: 
        begin
            en <= 4'b1101;
            num <= num3;
        end
        3'b100: 
        begin
            en <= 4'b1110;
            num <= num4;
        end
        endcase
    end

    always@(posedge clk)
    begin
        count <= count + 1;
        if(count == TMS)
        begin
            count <= 0;
            show <= show + 1;
            if(show == 4)
            begin
                show <= 1;
            end
        end
    end 
    
    always_comb
    begin
        if(S15 == 1)
        begin
            num1 = h1;
            num2 = h2;
            num3 = m1;
            num4 = m2;
        end
        else if(S15 == 0)
        begin
            num1 = m1;
            num2 = m2;
            num3 = s1;
            num4= s2;
        end
    end
   
    always_ff @(posedge clk)
    begin
        $display("h1 = %d,h2 = %d,m1 = %d,m2 = %d,s1 = %d,s2 = %d, num = ", h1, h2, m1, m2, s1, s2, num);
        if(reset == 1)
        begin
            h1 <= 0;
            h2 <= 0;
            m1 <= 0;
            m2 <= 0;
            s1 <= 0;
            s2 <= 0;
                  
        end
        else if(reset == 0)
        begin
            if(S5 == 0)
            begin
                h1 <= 0;
                h2 <= 0;
                m1 <= 0;
                m2 <= 0;
                s1 <= 0;
                s2 <= 0;
            end
            else if(S5 == 1)
            begin
                //秒表开始计时
                //小细节：这里我们使用阻塞赋值!!!
                s2 <= s2 + 1;
                if(s2 == 10)
                begin
                    s1 <= s1 + 1;
                    s2 <= 0;
                end
                if(s1 == 6 && s2 == 0)
                begin
                    s1 <= 0;
                    s2 <= 0;
                    m2 <= m2 + 1;
                end
                
                if(m2 == 10)
                begin
                    m1 <= m1 + 1;
                    m2 <= 0;
                end
                if(m1 == 6 && m2 == 0)
                begin
                    m1 <= 0;
                    m2 <= 0;
                    h2 <= h2 + 1;
                end
                
                if(h2 == 10)
                begin
                    h1 <= h1 + 1;
                    h2 <= 0;
                end
                if(h1 == 2 && h2 == 4)
                begin
                    h1 <= 0;
                    h2 <= 0;
                end
            end     
        end
    end
endmodule