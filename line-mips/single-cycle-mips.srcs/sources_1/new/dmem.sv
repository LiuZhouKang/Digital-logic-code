module dmem(input logic clk,
            input logic we,
            input logic[31:0]a,
            input logic[31:0]wd,
            output logic[31:0]rd);
	
	// 不要声明很大的数组，FPGA板子放不下
	logic[31:0]RAM[63:0];	// 注意！数据存储器容量最多只有64个字！
	assign rd = RAM[a[7:2]]; // word aligned
	
	//parameter T = 10000000;                //修改时间周期为10000000s
	//parameter T = 1;                //修改时间周期为1s
	parameter T = 0;                //修改时间周期为0s
	logic [45:0]count2 = 0;                 //时间周期计数器
	
	always_ff@(posedge clk)
	begin
	   if(count2 == T)
	   begin
	       count2 <= 0;
	       if(we)
	       begin
	           RAM[a[7:2]] <= wd;
	       end            
	   end
	   else
	   begin
	       count2 <= count2 + 1;
	   end
    end			
endmodule
