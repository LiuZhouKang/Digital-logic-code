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
    input logic clk,reset,
    output logic [10:0] display_out
    );
    logic [3:0] s = 0;
    
    parameter RefreshTime = 50000;			//这里将时间定为一个参数，便于理解和修改
    parameter T = 100000000;

    logic [2:0]sel = 0;						//sel信号决定亮起来的是四个数码管中的哪一个
    logic [19:0]count1 = 0;				//count最大是50000，因此20位2进制数是足够的
    logic [35:0] count2 = 0;
     
    always_ff@(posedge clk)
    begin
        //$display("s = ", s);
        case(sel)
        0: //展示num1
        begin
            display_out <= 11'b0111_0010010;//2
        end
        1: //展示num2
        begin
            display_out <= 11'b1011_1001111;//1
        end
        2: //展示num3
        begin          
            display_out <= 11'b1101_0000100;//9
        end
        3: //展示num4
        begin
            case(s)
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
        if(reset) s <= 0;
        else
        begin
            if(count2 == T)
            begin
                if(s == 9) s <= 0;
                else s <= s + 1;
                count2 <= 0;
            end
            else
            begin
                count2 <= count2 + 1;
            end
        end    
    end  
endmodule