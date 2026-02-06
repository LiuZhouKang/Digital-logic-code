module datapath(input logic clk,
                input logic reset,
                input logic memtoreg,
                input logic pcsrc,
                input logic alusrc,
                input logic regdst,
                input logic regwrite,
                input logic jump,                
                input logic sign_zero,                
                input logic [3:0] alucontrol,
                output logic zero,
                output logic [31:0] pc,
                input logic [31:0] instr,
                output logic [31:0] aluout,
                output logic [31:0] writedata,
                input logic [31:0] readdata,                
                input logic [4:0]targetreg,
                output logic [31:0]targetdata);
	
	logic[4:0] writereg;
	logic[31:0]pcnext,pcnextbr,pcplus4,pcbranch;
	logic[31:0]signimm,signimmsh;
	logic[31:0]srca,srcb;
	logic[31:0]result;
	//nextPC logic
	flopr#(.WIDTH(32)) pcreg(
		.clk(clk),
		.reset(reset),
		.d(pcnext),
		.q(pc) //pc <= pcnext
	);
	
	adder pcadd1(
		.a(pc),
		.b(32'b100),
		.y(pcplus4) //pc = pc + 4
	);
	
	sl2 immsh(
		.a(signimm),
		.y(signimmsh) // signimm = signimm << 2
	);
	
	adder pcadd2(
		.a(pcplus4),
		.b(signimmsh),
		.y(pcbranch)
	);
	
	mux2#(.WIDTH(32)) pcbrmux( //BTR
		.d0(pcplus4),
		.d1(pcbranch),		
		.d2(srca), //jr [rs]: PC = rsdata
		.opcode(instr[31:26]),
		.funct(instr[5:0]),
		.s(pcsrc),
		.y(pcnextbr)
	);
	
	mux2#(.WIDTH(32)) pcmux(
		.d0(pcnextbr),
		.d1({pcplus4[31:28],instr[25:0],2'b00}), //JTR
		.s(jump),	    		
		.y(pcnext)
	);
	
	// register file logic
	regfile rf(
		.clk(clk),
		.we3(regwrite),
		.ra1(instr[25:21]), //rs
		.ra2(instr[20:16]), //rt
		.wa3(writereg), //目的操作数
		.wd3(result),
		.rd1(srca), //rsdata-源操作数的数据
		.rd2(writedata), //rtdata-源操作数的数据
		
		.opcode(instr[31:26]),
		.targetdata(targetdata),
		.targetreg(targetreg),
		.pcplus4(pcplus4)
	);
	
	mux2#(.WIDTH(5)) wrmux(
		.d0(instr[20:16]),
		.d1(instr[15:11]),
		.s(regdst),
		.y(writereg)
	);
	
	mux2#(.WIDTH(32)) resmux(
		.d0(aluout),
		.d1(readdata),
		.s(memtoreg),
		.y(result)
	);
	
	signext se(
		.a(instr[15:0]),		
		.sign_zero(sign_zero),		
		.y(signimm)
	);
	
	//ALU logic
	mux2#(.WIDTH(32)) srcbmux(
		.d0(writedata),
		.d1(signimm),
		.s(alusrc),
		.y(srcb)
	);
	
	alu alu(
		.srca(srca),
		.srcb(srcb),		
		.shamt(instr[10:6]),		
		.alucontrol(alucontrol),
		.aluout(aluout),
		.zero(zero)
	);
endmodule
