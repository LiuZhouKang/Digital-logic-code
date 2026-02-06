module controller(input logic[5:0]op,
                  input logic[5:0]funct,                  
                  input logic [5:0]opcode,                                              
                  input logic zero,
                  output logic memtoreg,
                  output logic memwrite,
                  output logic pcsrc,
                  output logic alusrc,
                  output logic regdst,
                  output logic regwrite,
                  output logic jump,
                  
                  output logic sign_zero,
                  
                  output logic[3:0]alucontrol);
	logic [1:0] aluop;
	logic branch;
	maindec md(
		.op(op),
		.memtoreg(memtoreg),
		.memwrite(memwrite),
		.branch(branch),
		.alusrc(alusrc),
		.regdst(regdst),
		.regwrite(regwrite),
		
		.sign_zero(sign_zero),
		
		.jump(jump),
		.aluop(aluop)
	);
	
	aludec ad(
		.funct(funct),		
		.opcode(opcode),		
		.aluop(aluop),
		.alucontrol(alucontrol)
	);
	
	assign pcsrc = branch&zero;
endmodule
