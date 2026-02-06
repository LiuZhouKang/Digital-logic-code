module mips(input logic clk,
            input logic reset,
            output logic[31:0]pcF,
            input logic[31:0]instr, //
            output logic memwriteM,
            output logic[31:0]aluoutM,
            output logic[31:0]writedataM,
            input logic[31:0]readdataM,
            
            input logic [4:0]targetreg,
            output logic [31:0]targetdata);
	
	logic memtoregD,alusrcD,regdstD,regwriteD,jumpD,pcsrcD,zeroD,sign_zeroD, branchD, memwriteD;
	logic [3:0]alucontrolD;
	
	logic [31:0]instrD;
	
	controller c(
		.op(instrD[31:26]),
		.funct(instrD[5:0]),		
		.opcode(instrD[31:26]),
		
		//.zeroD(zero),
		.memtoregD(memtoregD),
		.memwriteD(memwriteD),
		//.pcsrcD(pcsrc),
		.alusrcD(alusrcD),
		.regdstD(regdstD),
		.regwriteD(regwriteD),		
		.sign_zeroD(sign_zeroD),		
		.jumpD(jumpD),
		.alucontrolD(alucontrolD),
		
		.branchD(branchD)
	);
	
	logic [1:0]forwardAE,forwardBE;
	logic forwardAD, forwardBD;
	logic StallD,StallF,FlushE;
	
	
    logic [4:0]rsD, rtD, rsE, rtE;
    logic [4:0]writeregM, writeregE, writeregW;
    logic regwriteE, regwriteM, regwriteW;
    logic memtoregE, memtoregM;
	hazard h(
            .rsD(rsD),
            .rtD(rtD),
            .rsE(rsE),
            .rtE(rtE),
            .writeregM(writeregM),
            .writeregE(writeregE),
            .writeregW(writeregW),
            .regwriteE(regwriteE),
            .regwriteM(regwriteM),
            .regwriteW(regwriteW),
            .memtoregE(memtoregE),
            .memtoregM(memtoregM),
            .branchD(branchD),
                                        
            .forwardAE(forwardAE),
            .forwardBE(forwardBE),
            .forwardAD(forwardAD),
            .forwardBD(forwardBD),
            .StallD(StallD),
            .StallF(StallF),
            .FlushE(FlushE)	        
	);
	
	datapath dp(
		.clk(clk),
		.reset(reset),
		.memtoregD(memtoregD),				
		//.pcsrcD(pcsrcD),
		.alusrcD(alusrcD),
		.regdstD(regdstD),
		.regwriteD(regwriteD),
		.jumpD(jumpD),		
		.sign_zeroD(sign_zeroD),		
		.alucontrolD(alucontrolD),
		//.zeroD(zeroD),
		
		.pcF(pcF),
		
		.instr(instr),
		.instrD(instrD),
		
		.aluoutM(aluoutM),
		.writedataM(writedataM),
		
		.memwriteM(memwriteM),
		.memwriteD(memwriteD),
		
		.readdataM(readdataM),
		
		
        .forwardAE(forwardAE),
        .forwardBE(forwardBE),
        .forwardAD(forwardAD),
        .forwardBD(forwardBD),
        .StallD(StallD),
        .StallF(StallF),
        .FlushE(FlushE),
        
        .rsD(rsD),
        .rtD(rtD),
        .rsE(rsE),
        .rtE(rtE),
        .writeregM(writeregM),
        .writeregE(writeregE),
        .writeregW(writeregW),
        .regwriteE(regwriteE),
        .regwriteM(regwriteM),
        .regwriteW(regwriteW),
        .memtoregE(memtoregE),
        .memtoregM(memtoregM),
        .branchD(branchD),
        			   
		.targetreg(targetreg),
		.targetdata(targetdata)
	);
endmodule
