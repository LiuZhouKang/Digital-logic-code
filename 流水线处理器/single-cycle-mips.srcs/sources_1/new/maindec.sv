module maindec(input logic[5:0]op,
               output logic memtoregD,
               output logic memwriteD,
               output logic branchD,
               output logic alusrcD,
               output logic regdstD,
               output logic regwriteD,               
               output logic sign_zeroD,               
               output logic jumpD,
               output logic[1:0]aluop);

	logic[9:0]controls;//这里也要记得改啊！！！
	assign {regwriteD,regdstD,alusrcD,branchD,memwriteD,memtoregD,jumpD,aluop, sign_zeroD} = controls;
		
	always_comb
		case(op)
			6'b000000:controls = 10'b1100000101;// RTYPE
			6'b100011:controls = 10'b1010010000;// LW
			6'b101011:controls = 10'b0010100000;// SW
			6'b000100:controls = 10'b0001000010;// BEQ
			6'b001000:controls = 10'b1010000000;// ADDI
			6'b000010:controls = 10'b0000001000;// J
			6'b000011:controls = 10'b0000001000;// Jal，虽然存在$ra = PC + 4，但是为了后面方便，我还是使得RegWrite = 0
			
			6'b001101:controls = 10'b1010000111;//ori
			6'b001100:controls = 10'b1010000111;//andi
			6'b001111:controls = 10'b1010000111 ;//lui
			6'b000101:controls = 10'b0001000111;//bne
			
			default: controls  = 10'bxxxxxxxxxx;// illegal op
		endcase
endmodule
