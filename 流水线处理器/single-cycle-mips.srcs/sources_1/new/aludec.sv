module aludec(input logic[5:0]funct,                
              input logic [5:0]opcode,
              input logic[1:0]aluop,                                          
              output logic[3:0]alucontrolD);
    
	always_comb
	case(aluop)
		2'b00:alucontrolD = 4'b0000;// add(for lw/sw/addi)
		2'b01:alucontrolD = 4'b0001;// sub(for beq)
		2'b10:
			case(funct)                    //R-type instructions
				6'b100000:alucontrolD = 4'b0000;// add
				6'b100010:alucontrolD = 4'b0001;// sub
				6'b100100:alucontrolD = 4'b0010;// and
				6'b100101:alucontrolD = 4'b0011;// or
				6'b101010:alucontrolD = 4'b0100;// slt
				6'b100110:alucontrolD = 4'b0101;//xor
				6'b000000:alucontrolD = 4'b0110;//sll
				6'b000010:alucontrolD = 4'b0111;//srl
				6'b000011:alucontrolD = 4'b1000;//sra
				default: alucontrolD  = 4'bxxxx;//???
			endcase
		2'b11:
		begin
		  case(opcode) //I, J, 伪指令
		      6'b000101:alucontrolD = 4'b1010;//bne		  		      		      
		      6'b001101:alucontrolD = 4'b0011;//ori
              6'b001100:alucontrolD = 4'b0010;//andi
              6'b001111:alucontrolD = 4'b1011;//lui
		  endcase
		end		
	endcase
endmodule
