`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/18 08:13:41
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

module clock(
    input logic clk,reset,seth, setm, sets,
    input logic S0,S5,S15,
    output logic [10:0] display_out
    );
    logic [3:0] h1 = 0, h2 = 0, m1 = 0, m2 = 0, s1 = 0, s2 = 0;
    logic [3:0] num1, num2, num3, num4;
    
    parameter RefreshTime = 50000;			//这里将时间定为一个参数，便于理解和修改
    parameter T = 100000000;
    parameter buttonTime = 10000000;
    
    logic [2:0]sel = 0;						//sel信号决定亮起来的是四个数码管中的哪一个
    logic [19:0]count1 = 0;				//count最大是50000，因此20位2进制数是足够的
    logic [45:0]count2 = 0;
    logic [35:0]count3 = 0;
    
    always_comb
    begin
        if(S15 == 1)
        begin
            num1 = h1;
            num2 = h2;
            num3 = m1;
            num4 = m2;
        end
        else
        begin
            num1 = m1;
            num2 = m2;
            num3 = s1;
            num4 = s2;
        end
    end

    always@(posedge clk) 
    begin
        case(sel)
        0: //展示num1
        begin
            case(num1)
            4'b0000: display_out <= 11'b0111_0000001;
            4'b0001: display_out <= 11'b0111_1001111;
            4'b0010: display_out <= 11'b0111_0010010;
            4'b0011: display_out <= 11'b0111_0000110;
            4'b0100: display_out <= 11'b0111_1001100;
            4'b0101: display_out <= 11'b0111_0100100;
            4'b0110: display_out <= 11'b0111_0100000;
            4'b0111: display_out <= 11'b0111_0001111;
            4'b1000: display_out <= 11'b0111_0000000;
            4'b1001: display_out <= 11'b0111_0000100;
            default: display_out <= 11'b1111_0000000;
            endcase
        end
        1: //展示num2
        begin
            case(num2)
            4'b0000: display_out <= 11'b1011_0000001;
            4'b0001: display_out <= 11'b1011_1001111;
            4'b0010: display_out <= 11'b1011_0010010;
            4'b0011: display_out <= 11'b1011_0000110;
            4'b0100: display_out <= 11'b1011_1001100;
            4'b0101: display_out <= 11'b1011_0100100;
            4'b0110: display_out <= 11'b1011_0100000;
            4'b0111: display_out <= 11'b1011_0001111;
            4'b1000: display_out <= 11'b1011_0000000;
            4'b1001: display_out <= 11'b1011_0000100;
            default: display_out <= 11'b1111_0000000;
            endcase
        end
        2: //展示num3
        begin          
            case(num3)
            4'b0000: display_out <= 11'b1101_0000001;
            4'b0001: display_out <= 11'b1101_1001111;
            4'b0010: display_out <= 11'b1101_0010010;
            4'b0011: display_out <= 11'b1101_0000110;
            4'b0100: display_out <= 11'b1101_1001100;
            4'b0101: display_out <= 11'b1101_0100100;
            4'b0110: display_out <= 11'b1101_0100000;
            4'b0111: display_out <= 11'b1101_0001111;
            4'b1000: display_out <= 11'b1101_0000000;
            4'b1001: display_out <= 11'b1101_0000100;
            default: display_out <= 11'b1111_0000000;
            endcase
        end
        3: //展示num4
        begin
            case(num4)
            4'b0000: display_out <= 11'b1110_0000001;
            4'b0001: display_out <= 11'b1110_1001111;
            4'b0010: display_out <= 11'b1110_0010010;
            4'b0011: display_out <= 11'b1110_0000110;
            4'b0100: display_out <= 11'b1110_1001100;
            4'b0101: display_out <= 11'b1110_0100100;
            4'b0110: display_out <= 11'b1110_0100000;
            4'b0111: display_out <= 11'b1110_0001111;
            4'b1000: display_out <= 11'b1110_0000000;
            4'b1001: display_out <= 11'b1110_0000100;
            default: display_out <= 11'b1111_0000000;
            endcase
        end
        default:
        begin
            display_out <= 11'b1111_1111111;
        end
        endcase
    end

    always_ff@(posedge clk) 
    begin
        if(count1 == RefreshTime)
        begin            
            sel <= sel + 3'd1;
            if( sel == 3'd4) 
            begin
                sel <= 3'd0;
            end
            count1 <= 11'd0;
        end
        else 
        begin
            count1 <= count1 + 11'd1;
        end
    end
    
    always_ff@(posedge clk)
    begin
        if(reset)
        begin
            h1 <= 0;
            h2 <= 0;
            m1 <= 0;
            m2 <= 0;
            s1 <= 0;
            s2 <= 0;
        end
        else
        begin
            if(S0)
            begin
                if(S5 == 0) //设置开始时间
                begin
                    if(count3 == buttonTime)
                    begin
                        count3 <= 0;
                        //set1控制小时
                        if(seth)
                        begin
                            h2 <= h2 + 1;
                            if(h2 == 10)
                            begin
                                h2 <= 0;
                                h1 <= h1 + 1;
                            end
                            
                            if(h1 == 2 && h2 == 4)
                            begin
                                h1 <= 0;
                                h2 <= 0;
                            end
                        end
                        //set2控制分钟
                        if(setm)
                        begin
                            m2 <= m2 + 1;
                            if(m2 == 10)
                            begin
                                m2 <= 0;
                                m1 <= m1 + 1;
                            end
                            
                            if(m1 == 6 && m2 == 0)
                            begin
                                m1 <= 0;
                                m2 <= 0;
                            end
                        end
                        //set3控制秒
                        if(sets)
                        begin
                            s2 <= s2 + 1;
                            if(s2 == 10)
                            begin
                                s2 <= 0;
                                s1 <= s1 + 1;
                            end
                            
                            if(s1 == 6 && s2 == 0)
                            begin
                                s1 <= 0;
                                s2 <= 0;
                            end
                        end            
                    end
                    else
                    begin
                        count3 <= count3 + 1;
                    end
                end
                else //时钟开始运行
                begin
                    if(count2 == T)
                    begin
                        count2 <= 0;
                        if(h1 == 2 && h2 == 3 && m1 == 5 && m2 == 9 && s1 == 5 && s2 == 9)
                        begin
                            h1 <= 0;
                            h2 <= 0;
                            m1 <= 0;
                            m2 <= 0;
                            s1 <= 0;
                            s2 <= 0;
                        end
                        else
                        begin
                            if(s2 == 9)
                            begin
                                s2 <= 0;
                                if(s1 == 5)
                                begin
                                    s1 <= 0;
                                    if(m2 == 9)
                                    begin
                                        m2 <= 0;
                                        if(m1 == 5)
                                        begin
                                            m1 <= 0;
                                            if(h2 == 9)
                                            begin
                                                h2 <= 0;
                                                h1 <= h1 + 1;
                                            end
                                            else
                                            begin
                                                h2 <= h2 + 1;
                                            end
                                        end
                                        else
                                        begin
                                            m1 <= m1 + 1;
                                        end
                                    end
                                    else
                                    begin
                                        m2 <= m2 + 1;
                                    end
                                end
                                else
                                begin
                                    s1 <= s1 + 1;
                                end
                            end
                            else
                            begin
                                s2 = s2 + 1;
                            end
                        end
                    end
                    else
                    begin
                        count2 <= count2 + 1;
                    end
                end
            end
        end 
    end
    
endmodule