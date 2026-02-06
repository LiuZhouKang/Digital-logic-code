module controller(input logic[5:0]op,
                  input logic[5:0]funct,                  
                  input logic [5:0]opcode,                                              
                  //input logic zeroD,
                  output logic memtoregD,
                  output logic memwriteD,
                  //output logic pcsrcD,
                  output logic alusrcD,
                  output logic regdstD,
                  output logic regwriteD,
                  output logic jumpD,                  
                  output logic sign_zeroD,                  
                  output logic[3:0]alucontrolD,
                  
                  output logic branchD);
	logic [1:0] aluopD;
	//logic branchD;
	maindec md(
		.op(op),
		.memtoreg(memtoregD),
		.memwrite(memwriteD),
		.branch(branchD),
		.alusrc(alusrcD),
		.regdst(regdstD),
		.regwrite(regwriteD),
		
		.sign_zero(sign_zeroD),
		
		.jump(jumpD),
		.aluop(aluopD)
	);
	
	aludec ad(
		.funct(funct),		
		.opcode(opcode),		
		.aluop(aluopD),
		.alucontrolD(alucontrolD)
	);
	
	//assign pcsrcD = branchD&zeroD;
endmodule
