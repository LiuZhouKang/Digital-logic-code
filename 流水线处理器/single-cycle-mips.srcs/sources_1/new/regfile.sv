module regfile(input logic clk,
               input logic we3, //regdst-决定rs还是rt是目的寄存器
               input logic[4:0] ra1, //rs
               input logic[4:0] ra2, //rt
               input logic[4:0] wa3, //即将被写入数据的寄存器
               input logic[31:0]wd3, //即将被写入目的寄存器的数据
               output logic[31:0]rd1, //rsdata
               output logic[31:0]rd2, //rtdata
               
               input logic [5:0]opcode,                              
               input logic [4:0]targetreg,
               output logic [31:0]targetdata,               
               input logic [31:0]pcplus4             
               );
	
	logic[31:0]rf[31:0];
	//three ported register file
	// read two ports combinationally
	// write third port on rising edge of clk
	// register 0 hardwired to0
	// note:for pipelined processor,write third port on falling edge of clk	
	
	//parameter T = 30000000;                //修改时间周期为1s
	parameter T = 1;                //修改时间周期为1s
	logic [45:0]count2 = 0;                 //时间周期计数器
	
	always_ff@(posedge clk)
	begin
	   if(count2 == T)
	   begin
	       count2 <= 0;
	       
           if(opcode == 6'b000011) //jar target :$ra(11111) = PC + 4
           begin
               rf[5'b11111] <= pcplus4; //$ra = PC + 4
           end         
	       
	       if(we3) //RegWrite == 1的时候才将数据写入到寄存器中去
	       begin
	           rf[wa3] <= wd3;
	       end
	   end
	   else
	   begin
	       count2 <= count2 + 1;
	   end
    end
    
//    always_ff@(posedge clk)
//    begin
//        rd1 <= (ra1!= 0)?rf[ra1]:0; //rsdata
//        rd2 <= (ra2!= 0)?rf[ra2]:0; //rtdata
//    end    		
	assign rd1 = (ra1!= 0)?rf[ra1]:0; //rsdata
	assign rd2 = (ra2!= 0)?rf[ra2]:0; //rtdata
	assign targetdata = rf[targetreg]; //追踪目标寄存器的值
	
endmodule
