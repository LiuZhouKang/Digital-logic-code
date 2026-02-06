module flopr#(parameter WIDTH = 8)
             (input logic clk,
              input logic reset,
              input logic[WIDTH-1:0]d,
              output logic[WIDTH-1:0]q);
	
	//修改读取指令的速度，改为每秒钟读取一条指令
	//parameter T = 30000000;                //修改时间周期为1s
	parameter T = 1;                //修改时间周期为1s
	logic [45:0]count2 = 0;                 //时间周期计数器
	
	always_ff@(posedge clk,posedge reset)
	begin
	   if(reset)
	       q <= 0;
	   else
	   begin
	       if(count2 == T)
           begin
               count2 <= 0;       
               q <= d;                           
           end
           else
           begin
               count2 <= count2 + 1;
           end
	   end    
    end
endmodule
