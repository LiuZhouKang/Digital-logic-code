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


module sevenseg
    (
    input logic [3:0] num,
    output logic [6:0] segments
    );
    //七段管显示译码器
    always_comb
    begin
        case(num)
                 //abc_defg
        4'b0000: segments = 7'b1111110;
        4'b0001: segments = 7'b0110000;
        4'b0010: segments = 7'b1101101;
        4'b0011: segments = 7'b1111001;
        4'b0100: segments = 7'b0110011;
        4'b0101: segments = 7'b1011011;
        4'b0110: segments = 7'b1011111;
        4'b0111: segments = 7'b1110000;
        4'b1000: segments = 7'b1111111;
        4'b1001: segments = 7'b1110011;
        default: segments = 7'b0000000;
        endcase
    end   
endmodule


module clock
(
    input clk, set1, set2, set3, set4, set5,
    output logic [6:0] segment1, segment2, segment3, segment4
);
    logic [3:0] h1, h2, m1, m2, s1, s2;
    logic [6:0] hsegment1, hsegment2, msegment1, msegment2, ssegment1, ssegment2;
      
    typedef enum logic [2:0] {S0, S1, S2, S3, S4, S5} statetype;
    statetype [2:0] state, nextstate;
    
    sevenseg(.num(h1), .segments(hsegment1));
    sevenseg(.num(h2), .segments(hsegment2));
    sevenseg(.num(m1), .segments(msegment1));
    sevenseg(.num(m2), .segments(msegment2));
    sevenseg(.num(s1), .segments(ssegment1));
    sevenseg(.num(s2), .segments(ssegment2));
   
    assign state = S0;//设置初始状态
    always_ff@(posedge clk)
    begin
        state <= nextstate;
    end
    //s1用来控制显示的是时分还是分秒
    always_comb
    begin
        case(state)
            S0: begin
                if(set2) nextstate = S1;
                else if(set3) nextstate = S2;
                else if(set4) nextstate = S3;
                else if(set5) nextstate = S4;
                end
            S1: if(set5) nextstate = S5;
            S2: if(set5) nextstate = S5;
            S3: if(set5) nextstate = S5;
            S4: if(set5) nextstate = S5;
            S5: if(set5) nextstate = S0;
        endcase
    end
    
    always_comb
    begin
        //初始化状态——所有参数全部赋值为0
        if(state == S0)
        begin
            h1= 4'b0000;
            h2 = 4'b0000;
            m1= 4'b0000;
            m2= 4'b0000;
            s1= 4'b0000;
            s2= 4'b0000;
        end
        //模式-设置开始时间
        else if(state == S1)
        begin
            //set2控制小时
            if(set2)
            begin
                h2 = h2 + 1;
                if(h2 == 10)
                begin
                    h2 = 0;
                    h1 = h1 + 1;
                end
                
                if(h1 == 2 && h2 == 4)
                begin
                    h1 = 0;
                    h2 = 0;
                end
            end
            //set3控制分钟
            else if(set3)
            begin
                m2 = m2 + 1;
                if(m2 == 10)
                begin
                    m2 = 0;
                    m1 = m1 + 1;
                end
                
                if(m1 == 6 && m2 == 0)
                begin
                    m1 = 0;
                    m2 = 0;
                end
            end
            //set4控制秒
            else if(set4)
            begin
                m2 = m2 + 1;
                if(m2 == 10)
                begin
                    m2 = 0;
                    m1 = m1 + 1;
                end
                
                if(m1 == 6 && m2 == 0)
                begin
                    m1 = 0;
                    m2 = 0;
                end
            end
        end
        //模式-秒表功能
        else if(state == S2)
        begin
            s2 = s2 + 1;
            
            if(s2 == 10)
            begin
                s1 = s1 + 1;
                s2 = 0;
            end
            if(s1 == 6 && s2 == 0)
            begin
                s1 = 0;
                s2 = 0;
                m2 = m2 + 1;
            end
            
            if(m2 == 10)
            begin
                m1 = m1 + 1;
                m2 = 0;
            end
            if(m1 == 6 && m2 == 0)
            begin
                m1 = 0;
                m2 = 0;
                h2 = h2 + 1;
            end
            
            if(h2 == 10)
            begin
                h1 = h1 + 1;
                h2 = 0;
            end
            if(h1 == 2 && h2 == 0)
            begin
                h1 = 0;
                h2 = 0;
            end
        end
        //模式-倒计时功能
        else if(state == S3)
        begin
            
        end
        else if(state == S4)
        begin
        
        end
        else if(state == S5)
        begin
        
        end     
    end
endmodule




