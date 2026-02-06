module top(input logic clk,
		   input logic reset,			
		   input logic s,//控制显示的是高四位还是第四位			
		   output logic success_led,
		   output logic fail_led,
		   output logic [10:0]display_out);
	logic[31:0]pcF,instr,writedataM,readdataM,dataadr;
	logic memwriteM;
	
	logic [31:0]targetdata;
	logic [4:0]targetreg = 5'b00010; //target = $2
	//logic [4:0]targetreg = 5'b11111; //target = $ra = $31
   
	//instantiate processor and memories
	mips mips(
		.clk(clk),
		.reset(reset),
		.pcF(pcF),
		.instr(instr),
		.memwriteM(memwriteM),
		.aluoutM(dataadr),
		.writedataM(writedataM),
		.readdataM(readdataM),
		
	    .targetdata(targetdata),
		.targetreg(targetreg)
	);
	
	//？？对于排空有疑问	
	imem imem(
		.a(pcF[7:2]),		
		.rd(instr)
	);
	dmem dmem(
		.clk(clk),
		.we(memwriteM), //
		.a(dataadr), //
		.wd(writedataM), //
		.rd(readdataM) //
	);
	
	// 加入两个led指示灯。当写入存储器地址84且数据是7时，点亮success_led灯
	// 如果第1次写入的地址不是80，点亮fail_led灯
	always_ff @(posedge clk,posedge reset)
		if (reset)
		begin
			success_led <= 1'b0;
			fail_led <= 1'b0;
		end
		else if (memwriteM == 1'b1)
		begin
			if (dataadr == 84 & writedataM == 52)
				success_led <= 1'b1;
			else if (dataadr != 80)
				fail_led <= 1'b1;
	end
	
	//这里我使用targetreg = $2, targetdata = [$2]来追踪目标寄存器，当当前代码为addi $2, $2, 1时我就直接取出$2的结果,并且显示在数码管上。
	parameter RefreshTime = 50000;			//四段共阳数码管的刷新时间
	logic [3:0] num1, num2, num3, num4;//四段共阳数码管显示的4个数字
	logic [2:0]sel = 0;						//sel信号决定亮起来的是四个数码管中的哪一个
	logic [19:0]count1 = 0;		            //刷新时间计数器
	
	always_comb
	begin
	   if(s == 0)//显示低四位
	   begin
	       num1 = targetdata[15:12];
	       num2 = targetdata[11:8];
	       num3 = targetdata[7:4];
	       num4 = targetdata[3:0];
	   end
	   else if(s == 1)//显示高四位
	   begin
	       num1 = targetdata[31:28];
	       num2 = targetdata[27:24];
	       num3 = targetdata[23:20];
	       num4 = targetdata[19:16];
	   end
	end
	
    always_ff@(posedge clk) 
    begin
        if(reset) display_out <= 11'b1111_0000000;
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
            4'b1010: display_out <= 11'b0111_0001000;
            4'b1011: display_out <= 11'b0111_1100000;
            4'b1100: display_out <= 11'b0111_0110001;
            4'b1101: display_out <= 11'b0111_1000010;
            4'b1110: display_out <= 11'b0111_0110000;
            4'b1111: display_out <= 11'b0111_0111000;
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
            4'b1010: display_out <= 11'b1011_0001000;
            4'b1011: display_out <= 11'b1011_1100000;
            4'b1100: display_out <= 11'b1011_0110001;
            4'b1101: display_out <= 11'b1011_1000010;
            4'b1110: display_out <= 11'b1011_0110000;
            4'b1111: display_out <= 11'b1011_0111000;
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
            4'b1010: display_out <= 11'b1101_0001000;
            4'b1011: display_out <= 11'b1101_1100000;
            4'b1100: display_out <= 11'b1101_0110001;
            4'b1101: display_out <= 11'b1101_1000010;
            4'b1110: display_out <= 11'b1101_0110000;
            4'b1111: display_out <= 11'b1101_0111000;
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
            4'b1010: display_out <= 11'b1110_0001000;
            4'b1011: display_out <= 11'b1110_1100000;
            4'b1100: display_out <= 11'b1110_0110001;
            4'b1101: display_out <= 11'b1110_1000010;
            4'b1110: display_out <= 11'b1110_0110000;
            4'b1111: display_out <= 11'b1110_0111000;
            default: display_out <= 11'b1111_0000000;
            endcase
        end
        default:
        begin
            display_out <= 11'b1111_0000000;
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
	
endmodule
