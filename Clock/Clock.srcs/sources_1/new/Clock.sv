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

//功能介绍：
//1.显示时分秒-通过S4开关来控制是显示时分还是分秒
//2.设置开始时间-通过S0 + S3或者S1 + S3来确定状态，再通过(seth, setm, sets)来控制时、分、秒
//3.S3决定时钟是否开始正常运行
//4.S0决定时钟是秒表或者正常的时钟状态
//5.S1决定时钟是倒计时状态
//6.S2决定时钟是闹钟状态
module clock(
    input logic clk,reset,seth, setm, sets,
    input logic S0, S1, S2, S3, S4,
    output logic led1, led2, led3, led4, led5, led6, led7, led8, led9, led10, led11, led12, led13, led14, led15, led16,
    output logic [10:0] display_out
    );
    logic [3:0] h1 = 0, h2 = 0, m1 = 0, m2 = 0, s1 = 0, s2 = 0;//当前时间
    logic [3:0] target_h1 = 0, target_h2 = 0, target_m1 = 0, target_m2 = 0, target_s1 = 0, target_s2 = 0;//闹铃时间
    logic [3:0] num1, num2, num3, num4;//四段共阳数码管显示的4个数字
    
    parameter RefreshTime = 50000;			//四段共阳数码管的刷新时间
    parameter T = 100000000;                //修改时间周期为1s
    parameter buttonTime = 10000000;        //设置按钮按下之后的响应速度
    
    logic [2:0]sel = 0;						//sel信号决定亮起来的是四个数码管中的哪一个
    logic [19:0]count1 = 0;		            //刷新时间计数器
    logic [45:0]count2 = 0;                 //时间周期计数器
    logic [45:0]count3 = 0;                 //响应时间计数器
    
    //组合逻辑：控制显示闹铃时间还是实际时间，显示时分还是分秒
    always_comb
    begin
        if(S2 == 1 && S3 == 0)
        begin
            if(S4 == 1)
            begin
                num1 = target_h1;
                num2 = target_h2;
                num3 = target_m1;
                num4 = target_m2;
            end
            else
            begin
                num1 = target_m1;
                num2 = target_m2;
                num3 = target_s1;
                num4 = target_s2;
            end        
        end
        else
        begin
            if(S4 == 1)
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
    end
        
    //实现时、分、秒在四段共阳数码管上的显示
    always_ff@(posedge clk) 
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
    //控制数码管的刷新速度，使得人眼看到4个数码管都有数字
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
    
    //模块控制：S0-实现时钟的运行以及秒表的实现，S1-实现倒计时，S2-实现闹钟，S3-控制时钟是运行还是停止，S4-控制数码管的显示（时分or分秒）
    always_ff@(posedge clk)
    begin
        $display("h1 = %d,h2 = %d,m1 = %d,m2 = %d,s1 = %d,s2 = %d,target_h1 = %d,target_h2 = %d,target_m1 = %d,target_m2 = %d,target_s1 = %d,target_s2 = %d",h1,h2,m1,m2,s1,s2,target_h1,target_h2,target_m1,target_m2,target_s1,target_s2);        
        if(reset)
        begin
            h1 <= 0;
            h2 <= 0;
            m1 <= 0;
            m2 <= 0;
            s1 <= 0;
            s2 <= 0;
            
            target_h1 <= 0;
            target_h2 <= 0;
            target_m1 <= 0;
            target_m2 <= 0;
            target_s1 <= 0;
            target_s2 <= 0;                  
            
            led1 <= 0;
            led2 <= 0;
            led3 <= 0;
            led4 <= 0;
            led5 <= 0;
            led6 <= 0;
            led7 <= 0;
            led8 <= 0;
            led9 <= 0;
            led10 <= 0;
            led11 <= 0;
            led12 <= 0;
            led13 <= 0;
            led14 <= 0;
            led15 <= 0;
            led16 <= 0;
        end
        else
        begin
            //功能一、二：设置开始时间并且时钟正常运行，当开始时间是00:00:00时，就是秒表功能
            if(S0)
            begin
                if(S3 == 0)
                begin
                    if(count3 == buttonTime)
                    begin
                        if(seth)
                        begin
                            if(h1 == 2 && h2 == 3)
                            begin
                                h1 <= 0;
                                h2 <= 0;
                            end
                            else
                            begin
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
                        end
                        if(setm)
                        begin
                            if(m1 == 5 && m2 == 9)
                            begin
                                m1 <= 0;
                                m2 <= 0;
                            end
                            else
                            begin
                                if(m2 == 9)
                                begin
                                    m2 <= 0;
                                    if(m1 == 5)
                                    begin
                                        m1 <= 0;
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
                        end
                        if(sets)
                        begin
                            if(s1 == 5 && s2 == 9)
                            begin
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
                                    end
                                    else
                                    begin
                                        s1 <= s1 + 1;
                                    end
                                end
                                else
                                begin
                                    s2 <= s2 + 1;
                                end
                            end
                        end                 
                        count3 <= 0;
                    end
                    else
                    begin
                        count3 <= count3 + 1;
                    end
                end                
                else if(S3 == 1)
                begin
                    if(count2 == T)
                    begin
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
                        count2 <= 0;    
                    end
                    else
                    begin
                        count2 <= count2 + 1;
                    end
                end
            end
            
            //功能三：倒计时功能
            else if(S1)
            begin          
                if(S3 == 0)
                begin
                    if(count3 == buttonTime)
                    begin
                        if(seth)
                        begin
                            if(h1 == 2 && h2 == 3)
                            begin
                                h1 <= 0;
                                h2 <= 0;
                            end
                            else
                            begin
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
                        end
                        if(setm)
                        begin
                            if(m1 == 5 && m2 == 9)
                            begin
                                m1 <= 0;
                                m2 <= 0;
                            end
                            else
                            begin
                                if(m2 == 9)
                                begin
                                    m2 <= 0;
                                    if(m1 == 5)
                                    begin
                                        m1 <= 0;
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
                        end
                        if(sets)
                        begin
                            if(s1 == 5 && s2 == 9)
                            begin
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
                                    end
                                    else
                                    begin
                                        s1 <= s1 + 1;
                                    end
                                end
                                else
                                begin
                                    s2 <= s2 + 1;
                                end
                            end
                        end                 
                        count3 <= 0;
                    end
                    else
                    begin
                        count3 <= count3 + 1;
                    end
                end
                else if(S3 == 1)
                begin
                    if(count2 == T)
                    begin
                        //加入一个特判-00:00:00的时候我们直接结束，避免产生负数
                        if(h1 == 0 && h2 == 0 && m1 == 0 && m2 == 0 && s1 == 0 && s2 == 0)
                        begin
                            h1 <= h1;
                            h2 <= h2;
                            m1 <= m1;
                            m2 <= m2;
                            s1 <= s1;
                            s2 <= s2;
                        end
                        else
                        begin
                            if(s2 == 0)
                            begin
                                s2 <= 9;
                                if(s1 == 0)
                                begin
                                    s1 <= 5;
                                    if(m2 == 0)
                                    begin
                                        m2 <= 9;
                                        if(m1 == 0)
                                        begin
                                            m1 <= 5;
                                            if(h2 == 0)
                                            begin
                                                h2 <= 9;
                                                if(h1 == 0)
                                                begin
                                                    //00：00：00直接结束程序，倒计时完成
                                                    h1 <= h1;
                                                    h2 <= h2;
                                                    m1 <= m1;
                                                    m2 <= m2;
                                                    s1 <= s1;
                                                    s2 <= s2;
                                                end
                                                else
                                                begin
                                                    h1 <= h1 - 1;
                                                end
                                            end
                                            else
                                            begin
                                                h2 <= h2 - 1;
                                            end
                                        end
                                        else
                                        begin
                                            m1 <= m1 - 1;
                                        end
                                    end
                                    else
                                    begin
                                        m2 = m2 - 1;
                                    end
                                end
                                else
                                begin
                                    s1 = s1 - 1;
                                end
                            end
                            else
                            begin
                                s2 = s2 - 1;
                            end
                        end
                        count2 <= 0;
                    end
                    else
                    begin
                        count2 <= count2 + 1;
                    end
                end 
            end
            
            //功能四：闹钟
            else if(S2)
            begin                
                //设置闹铃时间                
                if(S3 == 0)
                begin
                    if(count3 == buttonTime)
                    begin
                        if(seth)
                        begin
                            if(target_h1 == 2 && target_h2 == 3)
                            begin
                                target_h1 <= 0;
                                target_h2 <= 0;
                            end
                            else
                            begin
                                if(target_h2 == 9)
                                begin
                                    target_h2 <= 0;
                                    target_h1 <= target_h1 + 1;
                                end
                                else 
                                begin
                                    target_h2 <= target_h2 + 1;
                                end
                            end
                        end
                        if(setm)
                        begin
                            if(target_m1 == 5 && target_m2 == 9)
                            begin
                                target_m1 <= 0;
                                target_m2 <= 0;
                            end
                            else
                            begin
                                if(target_m2 == 9)
                                begin
                                    target_m2 <= 0;
                                    if(target_m1 == 5)
                                    begin
                                        target_m1 <= 0;
                                    end
                                    else
                                    begin
                                        target_m1 <= target_m1 + 1;
                                    end
                                end
                                else
                                begin
                                    target_m2 <= target_m2 + 1;
                                end
                            end
                        end
                        if(sets)
                        begin
                            if(target_s1 == 5 && target_s2 == 9)
                            begin
                                target_s1 <= 0;
                                target_s2 <= 0;
                            end
                            else 
                            begin
                                if(target_s2 == 9)
                                begin
                                    target_s2 <= 0;
                                    if(target_s1 == 5)
                                    begin
                                        target_s1 <= 0;
                                    end
                                    else
                                    begin
                                        target_s1 <= target_s1 + 1;
                                    end
                                end
                                else
                                begin
                                    target_s2 <= target_s2 + 1;
                                end
                            end
                        end                 
                        count3 <= 0;
                    end
                    else
                    begin
                        count3 <= count3 + 1;
                    end
                end                
                //时钟开始走，当时间大于等于闹铃时间的时候，led灯会亮
                else if(S3 == 1)
                begin
                    //实现当当前时间大于等于闹铃时间的话，led灯就会亮                 
                    if(h1 > target_h1 || (h1 == target_h1 && h2 > target_h2) || (h1 == target_h1 && h2 == target_h2 && m1 > target_m1) || (h1 == target_h1 && h2 == target_h2 && m1 == target_m1 && m2 > target_m2) || (h1 == target_h1 && h2 == target_h2 && m1 == target_m1 && m2 == target_m2 && s1 > target_s1) || (h1 == target_h1 && h2 == target_h2 && m1 == target_m1 && m2 == target_m2 && s1 == target_s1 && s2 >= target_s2))
                    begin
                        led1 <= 1;
                        led2 <= 1;
                        led3 <= 1;
                        led4 <= 1;
                        led5 <= 1;
                        led6 <= 1;
                        led7 <= 1;
                        led8 <= 1;
                        led9 <= 1;
                        led10 <= 1;
                        led11 <= 1;
                        led12 <= 1;
                        led13 <= 1;
                        led14 <= 1;
                        led15 <= 1;
                        led16 <= 1;
                    end
                    else
                    begin
                        led1 <= 0;
                        led2 <= 0;
                        led3 <= 0;
                        led4 <= 0;
                        led5 <= 0;
                        led6 <= 0;
                        led7 <= 0;
                        led8 <= 0;
                        led9 <= 0;
                        led10 <= 0;
                        led11 <= 0;
                        led12 <= 0;
                        led13 <= 0;
                        led14 <= 0;
                        led15 <= 0;
                        led16 <= 0;
                    end 
                    if(count2 == T)
                    begin                        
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
                        count2 <= 0;    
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