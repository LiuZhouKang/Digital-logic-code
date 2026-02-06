module mux2#(parameter WIDTH = 8)
            (input logic[WIDTH-1:0]d0,
             input logic[WIDTH-1:0]d1,             
             input logic [WIDTH-1:0]d2,
             input logic [5:0]opcode, funct,             
             input logic s,                          
             output logic[WIDTH-1:0]y);
	
	always_comb
	begin
       if(opcode == 6'b000000 & funct == 6'b001000) //jr rs: PC = [rs]-rsdata
       begin
            y = d2;
       end
       else
       begin
            y = s?d1:d0;      
       end
	end
	//assign y = s?d1:d0;
endmodule
