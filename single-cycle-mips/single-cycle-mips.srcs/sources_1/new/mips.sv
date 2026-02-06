module mips(input logic clk,
            input logic reset,
            output logic[31:0]pc,
            input logic[31:0]instr,
            output logic memwrite,
            output logic[31:0]aluout,
            output logic[31:0]writedata,
            input logic[31:0]readdata,
            
            input logic [4:0]targetreg,
            output logic [31:0]targetdata);
	
	logic memtoreg,alusrc,regdst,regwrite,jump,pcsrc,zero,sign_zero;
	logic [3:0] alucontrol;
	
	controller c(
		.op(instr[31:26]),
		.funct(instr[5:0]),
		
		.opcode(instr[31:26]),
		
		.zero(zero),
		.memtoreg(memtoreg),
		.memwrite(memwrite),
		.pcsrc(pcsrc),
		.alusrc(alusrc),
		.regdst(regdst),
		.regwrite(regwrite),
		
		.sign_zero(sign_zero),
		
		.jump(jump),
		.alucontrol(alucontrol)
	);
	
	datapath dp(
		.clk(clk),
		.reset(reset),
		.memtoreg(memtoreg),
		.pcsrc(pcsrc),
		.alusrc(alusrc),
		.regdst(regdst),
		.regwrite(regwrite),
		.jump(jump),
		
		.sign_zero(sign_zero),
		
		.alucontrol(alucontrol),
		.zero(zero),
		.pc(pc),
		.instr(instr),
		.aluout(aluout),
		.writedata(writedata),
		.readdata(readdata),
		
	    .targetdata(targetdata),
		.targetreg(targetreg)
	);
endmodule
