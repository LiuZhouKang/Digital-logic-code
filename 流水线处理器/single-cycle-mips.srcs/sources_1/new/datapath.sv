module datapath(input logic clk,
                input logic reset,
                input logic memtoregW,
                input logic pcsrcM, ///
                input logic alusrcE,
                input logic regdstE,
                input logic regwriteW,
                input logic jumpW,                
                input logic sign_zeroD, //                
                input logic [3:0] alucontrolE,
                output logic zeroM,
                output logic [31:0] pc,
                input logic [31:0] instr,
                output logic [31:0] aluoutM, //
                output logic [31:0] writedataM, //
                input logic [31:0] readdata,                
                input logic [4:0]targetreg,
                output logic [31:0]targetdata);
	
	logic[31:0]pcnext,pcnextbr,pcplus4F,pcbranch;
	logic[31:0]signimm,signimmsh;
	logic[31:0]srca;
	logic[31:0]resultW;	
	logic zero;
    logic [31:0]aluout;
		
	logic [31:0]instrD;
	logic [31:0]pcplus4D;
	always_ff@(posedge clk)
	begin
	   if(reset)
	   begin
	       instrD <= 0;
           pcplus4D <= 0;
	   end
	   else
	   begin
	       instrD <= instr;
	       pcplus4D <= pcplus4F;
	   end
	end
	
	logic [31:0]srcaE;
	logic [31:0]srcbE;
	logic [31:0]writedataE;
	
	logic [4:0]rtE, rdE;
	logic [31:0]signimmE;
	logic [31:0]pcplus4E;
	always_ff@(posedge clk)
	begin
	   if(reset)
	   begin
	       srcaE <= 0;
	       writedataE <= 0;
	       
	       rtE <= 0;
	       rdE <= 0;
	       signimmE <= 0;
	       pcplus4E <= 0;	       
	   end
	   else
	   begin
	       srcaE <= srca;
	       writedataE <= writedata;
	       
	       rtE <= instrD[20:16];
	       rdE <= instrD[15:11];
	       signimmE <= signimm;
	       pcplus4E <= pcplus4D;
	   end
	end
	
	logic [31:0]aluoutM, writedataM;
	logic [4:0]writeregM;
	logic [31:0]pcbranchM;
	always_ff@(posedge clk)
	begin
	   if(reset)
	   begin
	       zeroM <= 0;
	       aluoutM <= 0;
	       writedataM <= 0;
	       writeregM <= 0;
	       pcbranchM <= 0;
	   end
	   else
	   begin
	       zeroM <= zero;
	       aluoutM <= aluout;
	       writedataM <= writedataE;
	       writeregM <= writeregE;
	       pcbranchM <= pcbranch;
	   end
	end
	
	logic [31:0]aluoutW;
	logic [31:0]readdataW;
	logic [4:0]writeregW;
	always_ff@(posedge clk)
	begin
	   if(reset)
	   begin
	       aluoutW <= 0;
	       readdataW <= 0;	     
	       writeregW <= 0;
	   end
	   else
	   begin
	       aluoutW <= aluoutM;
	       readdataW <= readdata;	    
	       writeregW <= writeregM;
	   end
	end
	
	
	//nextPC logic
	flopr#(.WIDTH(32)) pcreg(
		.clk(clk),
		.reset(reset),
		.d(pcnext),
		.q(pc) //pc <= pcnext
	);
	
	adder pcadd1(
		.a(pcF),
		.b(32'b100),
		.y(pcplus4F) //pc = pc + 4
	);
	
	sl2 immsh(
		.a(signimmE),
		.y(signimmsh) // signimm = signimm << 2
	);
	
	adder pcadd2(
		.a(pcplus4E),
		.b(signimmsh),
		.y(pcbranch)
	);
	
	mux2#(.WIDTH(32)) pcbrmux( //BTR
		.d0(pcplus4F),
		.d1(pcbranchM),		
		.d2(srcaE), //jr [rs]: PC = rsdata
		.opcode(instrD[31:26]),
		.funct(instrD[5:0]),
		.s(pcsrcM),
		.y(pcnextbr)
	);
	
	mux2#(.WIDTH(32)) pcmux(
		.d0(pcnextbr),
		.d1({pcplus4F[31:28],instrD[25:0],2'b00}), //JTR
		.s(jumpW),	    		
		.y(pcnext)
	);
	
	// register file logic
	regfile rf(
		.clk(clk),
		.we3(regwriteW),
		.ra1(instrD[25:21]), //rs
		.ra2(instrD[20:16]), //rt
		.wa3(writeregW), //目的操作数
		.wd3(resultW),		
		.rd1(srca), //rsdata-源操作数的数据
		.rd2(writedata), //rtdata-源操作数的数据
		
		.opcode(instrD[31:26]),
		.targetdata(targetdata),
		.targetreg(targetreg),
		.pcplus4(pcplus4E) /////
	);
	
	mux2#(.WIDTH(5)) wrmux(
		.d0(rte),
		.d1(rde),
		.s(regdstE),
		.y(writeregE)
	);
	
	mux2#(.WIDTH(32)) resmux(
		.d0(aluoutW),
		.d1(readdataW),
		.s(memtoregW),
		.y(resultW)
	);
	
	signext se(
		.a(instrD[15:0]),		
		.sign_zero(sign_zeroD),		
		.y(signimm)
	);
	
	//ALU logic
	mux2#(.WIDTH(32)) srcbmux(
		.d0(writedataE),
		.d1(signimmE),
		.s(alusrcE),
		.y(srcbE)
	);
    

	alu alu(
		.srca(srcaE),
		.srcb(srcbE),		
		.shamt(instrD[10:6]), //		
		.alucontrol(alucontrol),
		.aluout(aluout),
		.zero(zero)
	);
	
endmodule
