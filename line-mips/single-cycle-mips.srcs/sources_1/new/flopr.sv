module flopr#(parameter WIDTH = 8)
             (input logic clk,
              input logic reset,
              
              input logic EN,
              
              input logic[WIDTH-1:0]d,
              output logic[WIDTH-1:0]q);	
	
	
//	always_ff@(posedge clk,posedge reset)
//	begin
//        if(reset)
//        begin
//            q <= 0;
//        end    
//        else
//        begin
//            if(EN == 1)
//            begin
//                q <= q;
//            end
//            else
//            begin
//                q <= d;
//            end
//        end
//    end
    
    //修改读取指令的速度，改为每秒钟读取一条指令
	//parameter T = 10000000;                //修改时间周期为10000000s
	//parameter T = 1;                //修改时间周期为1s
	parameter T = 0;                //修改时间周期为0s
	logic [45:0]count2 = 0;                 //时间周期计数器
	always_ff@(posedge clk,posedge reset)
	begin
        if(reset)
        begin
            q <= 0;
        end    
        else
        begin
            if(count2 == T)
            begin
                count2 <= 0;
                if(EN == 1)
                begin
                    q <= q;
                end
                else
                begin
                    q <= d;
                end            
            end
            else
            begin
                count2 <= count2 + 1;
            end
        end
    end
    
endmodule
