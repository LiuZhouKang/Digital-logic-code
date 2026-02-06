module mips(input logic clk,
            input logic reset,
            output logic[31:0]pc,
            input logic[31:0]instr,
            output logic memwriteM, // 
            output logic[31:0]aluoutM, //
            output logic[31:0]writedataM, //
            input logic[31:0]readdata,
            
            input logic [4:0]targetreg,
            output logic [31:0]targetdata);
	
//	logic memtoreg,alusrc,regdst,regwrite,jump,pcsrc,zero,sign_zero;
//	logic [3:0] alucontrol;
    logic zeroM;
    logic memtoregE,memwriteE,alusrcE,regdstE,regwriteE,sign_zeroD;
    logic regwriteM,memtoregM;
    logic regwriteW,memtoregW,jumpW;           
    logic[3:0]alucontrolE;
    logic pcsrcM;
  
	controller c(
		.op(instr[31:26]),
		.funct(instr[5:0]),		
		.opcode(instr[31:26]),		
		.clk(clk),
		.reset(reset),		
        .zeroM(zeroM),                                    
        .memtoregE(memtoregE),//
        .memwriteE(memwriteE),//
        .alusrcE(alusrcE),//
        .regdstE(regdstE),//
        .regwriteE(regwriteE),//                
        .sign_zeroD(sign_zeroD), //                       
        .alucontrolE(alucontrolE),//        
        .regwriteM(regwriteM),//
        .memtoregM(memtoregM),//
        .memwriteM(memwriteM),//
        .pcsrcM(pcsrcM),                      
        .regwriteW(regwriteW),//
        .memtoregW(memtoregW),   //
        .jumpW(jumpW)     
	);
	
	datapath dp(
		.clk(clk),
		.reset(reset),		
		.memtoregW(memtoregW),		
		.pcsrcM(pcsrcM),
		.alusrcE(alusrcE),
		.regdstE(regdstE),
		.regwriteW(regwriteW),
		.jumpW(jumpW),		
		.sign_zeroD(sign_zeroD),		
		.alucontrolE(alucontrolE),
		.zeroM(zeroM),
		.pc(pc),
		.instr(instr),
		.aluoutM(aluoutM),
		.writedataM(writedataM),
		.readdata(readdata),		
	    .targetdata(targetdata),
		.targetreg(targetreg)
	);
endmodule
