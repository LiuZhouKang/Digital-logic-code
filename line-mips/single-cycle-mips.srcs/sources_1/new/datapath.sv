module datapath(input logic clk,
                input logic reset,
                
                input logic memtoregD,
                //input logic pcsrcD,
                input logic alusrcD,
                input logic regdstD,
                input logic regwriteD,
                input logic jumpD,                
                input logic sign_zeroD,                
                input logic [3:0] alucontrolD,
                //output logic zeroD,
                
                output logic [31:0] pcF,
                
                input logic [31:0]instr,
                output logic [31:0]instrD,
                
                output logic [31:0] aluoutM,
                output logic [31:0] writedataM,
                
                output logic memwriteM,
                input logic memwriteD,
                
                input logic [31:0] readdataM,            
                
                input logic StallF,
                input logic StallD,
                input logic forwardAD,
                input logic forwardBD,
                input logic FlushE,
                input logic [1:0]forwardAE,
                input logic [1:0]forwardBE,
                
                output logic [4:0]rsD,
                output logic [4:0]rtD,
                output logic [4:0]rsE,
                output logic [4:0]rtE,
                output logic [4:0]writeregM,
                output logic [4:0]writeregE,
                output logic [4:0]writeregW,
                output logic regwriteE,
                output logic regwriteM,
                output logic regwriteW,
                output logic memtoregE,
                output logic memtoregM,
                input logic branchD,
                                                                
                input logic [4:0]targetreg,
                output logic [31:0]targetdata);
	
//	logic[4:0] writereg;
//	logic[31:0]pcnext,pcnextbr,pcplus4,pcbranch;
//	logic[31:0]signimm,signimmsh;
//	logic[31:0]srca,srcb;
//	logic[31:0]result;
	
	//logic [4:0]writeregE, writeregM, writeregW;
	logic [31:0]pcnext;
	logic [31:0]pcplus4F, pcplus4D;
	logic [31:0]pcbranchD;
	logic [31:0]signimmD, signimmshD;
	logic [31:0]srcaE , srcbE;
	logic [31:0]resultW;
	
	logic [31:0]rsdataD;
	logic [31:0]rtdataD; 
	//logic memwriteD;
	logic equalD;
	logic [1:0]pcsrcD;
	logic [4:0]rdD;
	logic [31:0]rd1dataD;
	logic [31:0]rd2dataD;
	logic [4:0]shamtD;
	
	logic memwriteE;
	logic [3:0]alucontrolE;
	logic alusrcE;
	logic regdstE;
	logic [31:0]rsdataE;
	logic [31:0]rtdataE;
	logic [4:0]rdE;
	logic [31:0]signimmE;
	logic [31:0]writedataE;
	logic [31:0]aluoutE;
	logic [4:0]shamtE;

	
	logic memtoregW;
	logic [31:0]readdataW;
	logic [31:0]aluoutW; 
	
    
    //parameter T = 10000000;                //修改时间周期为10000000s
	//parameter T = 1;                //修改时间周期为1s
	parameter T = 0;                //修改时间周期为0s
	logic [45:0]count3 = 0;                 //时间周期计数器
    logic [45:0]count4 = 0;                //时间周期计数器
    logic [45:0]count5 = 0;                 //时间周期计数器
    logic [45:0]count6 = 0;                 //时间周期计数器
	
//    //F->D阶段
//    always_ff@(posedge clk) ///////
//    begin    
//        if(reset)
//        begin
//            instrD <= 0;
//            pcplus4D <= 0;
//        end
//        else
//        begin
//            if((pcsrcD[1] | pcsrcD[0]) == 1)//F->D段的CLR-简单来说就是相当于插入一个空操作“nop指令 addi $0, $0, 0”
//            begin
//                instrD <= 32'h20000000;
//                pcplus4D <= pcplus4F;
//            end
//            else
//            begin
//                if(StallD == 0)//StallD:是否发生"阻塞"的标志
//                begin
//                    instrD <= instr;
//                    pcplus4D <= pcplus4F;
//                end
////                else//阻塞-保持原来的值不变
////                begin
////                    instrD <= instrD;
////                    pcplus4D <= pcplus4D;
////                end
//            end
//        end
//    end
    //F->D阶段
    always_ff@(posedge clk)
    //always_ff@(posedge clk,posedge reset)
    begin    
        if(reset)
        begin
            instrD <= 0;
            pcplus4D <= 0;
        end
        else
        begin
            if(count3 == T)
            begin
                count3 <= 0;
                if((pcsrcD[1] | pcsrcD[0]) == 1)//F->D段的CLR-简单来说就是相当于插入一个空操作"nop指令 addi $0, $0, 0"
                begin
                    instrD <= 32'h20000000;
                    pcplus4D <= pcplus4D;
                end
                else
                begin
                    if(StallD == 0)//StallD:是否发生"阻塞"的标志
                    begin
                        instrD <= instr;
                        pcplus4D <= pcplus4F;
                    end
                end                              
            end
            else
            begin
                count3 <= count3 + 1;
            end        
        end
    end
	
//	//D->E阶段
//	always_ff@(posedge clk)
//	begin
//	   if(reset)
//	   begin
//           regwriteE <= 1;
//           memtoregE <= 0;
//           memwriteE <= 0;
//           alucontrolE <= 0;
//           alusrcE <= 1;
//           regdstE <= 0;
           
//           rsdataE <= 0;
//           rtdataE <= 0;           
//           rsE <= 0;
//           rtE <= 0; 
//           rdE <= 0; 
//           signimmE <= 0;	        	          
//	   end
//	   else
//	   begin
//	   	   if(FlushE == 1) //CLR-刷新功能:相当于插入nop-空操作 addi $0, $0, $0,清空E段的控制 处理器阻塞由于装入或者控制冲突
//           begin
//               regwriteE <= 1;
//               memtoregE <= 0;
//               memwriteE <= 0;
//               alucontrolE <= 0;
//               alusrcE <= 1;
//               regdstE <= 0;
               
//               rsdataE <= 0;
//               rtdataE <= 0;           
//               rsE <= 0;
//               rtE <= 0;
//               rdE <= 0;
//               signimmE <= 0;                                        
//           end
//           else
//           begin
//               regwriteE <= regwriteD;
//               memtoregE <= memtoregD;
//               memwriteE <= memwriteD;
//               alucontrolE <= alucontrolD;
//               alusrcE <= alusrcD;
//               regdstE <= regdstD;
               
//               rsdataE <= rsdataD;
//               rtdataE <= rtdataD;           
//               rsE <= rsD; 
//               rtE <= rtD; 
//               rdE <= rdD; 
//               signimmE <= signimmD;
//           end
//	   end
//	end
	//D->E阶段
	always_ff@(posedge clk)
	//always_ff@(posedge clk,posedge reset)
	begin
	   if(reset)
	   begin
           regwriteE <= 1;
           memtoregE <= 0;
           memwriteE <= 0;
           alucontrolE <= 0;
           alusrcE <= 1;
           regdstE <= 0;
           
           rsdataE <= 0;
           rtdataE <= 0;           
           rsE <= 0;
           rtE <= 0; 
           rdE <= 0; 
           signimmE <= 0;
           shamtE <= 0;	        	          
	   end
	   else
	   begin
	       if(count4 == T)
	       begin
	           count4 <= 0;
               if(FlushE == 1) //CLR-刷新功能:相当于插入nop-空操作 addi $0, $0, $0,清空E段的控制 处理器阻塞由于装入或者控制冲突
               begin
                   regwriteE <= 1;
                   memtoregE <= 0;
                   memwriteE <= 0;
                   alucontrolE <= 0;
                   alusrcE <= 1;
                   regdstE <= 0;
                   
                   rsdataE <= 0;
                   rtdataE <= 0;           
                   rsE <= 0;
                   rtE <= 0;
                   rdE <= 0;
                   signimmE <= 0;
                   shamtE <= 0;                                    
               end
               else
               begin
                   regwriteE <= regwriteD;
                   memtoregE <= memtoregD;
                   memwriteE <= memwriteD;
                   alucontrolE <= alucontrolD;
                   alusrcE <= alusrcD;
                   regdstE <= regdstD;
                   
                   rsdataE <= rsdataD;
                   rtdataE <= rtdataD;           
                   rsE <= rsD; 
                   rtE <= rtD; 
                   rdE <= rdD; 
                   signimmE <= signimmD;
                   shamtE <= shamtD;
               end	           	           	           
	       end
	       else
	       begin
	           count4 <= count4 + 1;
	       end
	   end
	end
		
//	//E->M阶段
//	always_ff@(posedge clk)
//	begin
//	   if(reset)
//	   begin
//	       regwriteM <= 1;
//           memtoregM <= 0;
//           memwriteM <= 0;
           
//           aluoutM <= 0;
//           writedataM <= 0;
//           writeregM <= 0;
//	   end
//	   else
//	   begin
//	       regwriteM <= regwriteE;
//           memtoregM <= memtoregE;
//           memwriteM <= memwriteE;
           
//           aluoutM <= aluoutE;
//           writedataM <= writedataE;
//           writeregM <= writeregE;
//	   end
//	end

	//E->M阶段
	always_ff@(posedge clk)
	//always_ff@(posedge clk,posedge reset)
	begin
	   if(reset)
	   begin
	       regwriteM <= 1;
           memtoregM <= 0;
           memwriteM <= 0;
           
           aluoutM <= 0;
           writedataM <= 0;
           writeregM <= 0;
	   end
	   else
	   begin
	       if(count5 == T)
	       begin
	           count5 <= 0;
	           regwriteM <= regwriteE;
               memtoregM <= memtoregE;
               memwriteM <= memwriteE;
               
               aluoutM <= aluoutE;
               writedataM <= writedataE;
               writeregM <= writeregE;
	       end
	       else
	       begin
	           count5 <= count5 + 1;
	       end
	   end
	end
	
//	//M->W阶段
//	always_ff@(posedge clk)
//	begin
//	   if(reset)
//	   begin
//            regwriteW <= 1;        	   
//            memtoregW <= 0;
                   
//            readdataW <= 0;
//            aluoutW <= 0;
//            writeregW <= 0;		       
//	   end
//	   else
//	   begin
//	        regwriteW <= regwriteM;        	   
//            memtoregW <= memtoregM;
                       
//            readdataW <= readdataM;
//            aluoutW <= aluoutM;
//            writeregW <= writeregM;	
//	   end     
//	end	

	//M->W阶段
	always_ff@(posedge clk)
	//always_ff@(posedge clk,posedge reset)
	begin
	   if(reset)
	   begin
            regwriteW <= 1;        	   
            memtoregW <= 0;
                   
            readdataW <= 0;
            aluoutW <= 0;
            writeregW <= 0;		       
	   end
	   else
	   begin
	       if(count6 == T)
	       begin
	           count6 <= 0;
	           regwriteW <= regwriteM;        	   
               memtoregW <= memtoregM;
                   
               readdataW <= readdataM;
               aluoutW <= aluoutM;
               writeregW <= writeregM;	 
	       end
	       else
	       begin
	           count6 <= count6 + 1;
	       end
	   end     
	end	    			
	
	//’->F阶段	
	//nextPC logic
	flopr#(.WIDTH(32)) pcreg(
		.clk(clk),
		.reset(reset),
		
		.EN(StallF),/////////取反StallF
		
		.d(pcnext),
		.q(pcF) //pc <= pcnext
	);
	
	//'->F阶段	
	adder pcadd1(
		.a(pcF),
		.b(32'b100),
		.y(pcplus4F) //pc = pc + 4
	);
	
//	//'->F阶段
//	mux2#(.WIDTH(32)) pcbrmux( //BTR
//		.d0(pcplus4F),
//		.d1(pcbranchD),
//		.d2({pcplus4D[31:28],instrD[25:0],2'b00}),	
//		//.d3(srca), //jr [rs]: PC = rsdata
//		//.opcode(instr[31:26]),
//		//.funct(instr[5:0]),
//		.s(pcsrcD),
//		.y(pcnext)
//	);
    //'->F阶段
	mux2#(.WIDTH(32)) pcbrmux( //BTR
		.d0(pcplus4F),
		.d1(pcbranchD),
		.d2({pcplus4D[31:28],instrD[25:0],2'b00}),	
		//.d3(srcaE), //jr [rs]: PC = rsdata
		.d3(rsdataD), //jr [rs]: PC = rsdata
		.opcode(instrD[31:26]),
		.funct(instrD[5:0]),
		.s(pcsrcD),
		.y(pcnext)
	);
	
//	mux2#(.WIDTH(32)) pcmux(
//		.d0(pcnextbr),
//		.d1({pcplus4[31:28],instr[25:0],2'b00}), //JTR
//		.s(jump),	    		
//		.y(pcnext)
//	);
	
	//D阶段
	assign rsD = instrD[25:21];
	assign rtD = instrD[20:16];
	assign rdD = instrD[15:11];
	
    signext se(
    .a(instrD[15:0]),		
    .sign_zero(sign_zeroD),		
    .y(signimmD)
	);
	
	//D阶段
	sl2 immsh(
		.a(signimmD),
		.y(signimmshD) // signimm = signimm << 2
	);
	
	//D阶段
	adder pcadd2(
		.a(pcplus4D),
		.b(signimmshD),
		.y(pcbranchD)
	);
	
	//D阶段
	// register file logic
	regfile rf(
		.clk(clk),
		.we3(regwriteW),
		.ra1(instrD[25:21]), //rs
		.ra2(instrD[20:16]), //rt
		.wa3(writeregW), //目的操作数
		.wd3(resultW),
		.rd1(rd1dataD), //rsdata-源操作数的数据
		.rd2(rd2dataD), //rtdata-源操作数的数据
		
		.opcode(instrD[31:26]),
		.targetdata(targetdata),
		.targetreg(targetreg),
		.pcplus4(pcplus4D)
	);
	
	//D阶段
	always_comb
	begin
	   if(forwardAD == 0)
	   begin
	       rsdataD = rd1dataD;
	   end
	   else
	   begin
	       rsdataD = aluoutM;
	   end
	   
	   if(forwardBD == 0)
	   begin
	       rtdataD = rd2dataD;
	   end
	   else
	   begin
	       rtdataD = aluoutM;
	   end
	end
	
	//D阶段
	assign shamtD = instrD[10:6];
	assign equalD = (rsdataD == rtdataD); 
	//assign pcsrcD = {{jumpD},{(equalD & branchD)}};
	
	//添加bne功能
	always_comb
	begin
	   if(instrD[31:26] == 5'b000101)
	   begin
	       if(rsdataD != rtdataD)
	       begin
	           pcsrcD = 2'b01;//branch
	       end
	       else
	       begin
	           pcsrcD = 2'b01;//not branch
	       end	       
	   end
	   else
	   begin
	       pcsrcD = {{jumpD},{(equalD & branchD)}};
	   end	   	
	end
	
	
	//E阶段
	//wrmux
	always_comb
	begin
	   if(regdstE == 0)
	   begin
	       writeregE = rtE;
	   end
	   else
	   begin
	       writeregE = rdE;
	   end
	end
//	mux2#(.WIDTH(5)) wrmux(
//		//.d0(instr[20:16]),
//		//.d1(instr[15:11]),
//		.d0(rtE),
//		.d1(rdE),
//		.s(regdstE),
//		.y(writeregE)
//	);
	
	//E阶段
	always_comb
	begin
	   if(forwardAE == 2'b00)
	   begin
	       srcaE = rsdataE;
	   end
	   else if(forwardAE == 2'b01)
	   begin
	       srcaE = resultW;
	   end
	   else if(forwardAE == 2'b10)
	   begin
	       srcaE = aluoutM;
	   end
	   
	   if(forwardBE == 2'b00)
	   begin
	       writedataE = rtdataE;
	   end
	   else if(forwardBE == 2'b01)
	   begin
	       writedataE = resultW;
	   end
	   else if(forwardBE == 2'b10)
	   begin
	       writedataE = aluoutM;
	   end
	end
    
    //E阶段
    always_comb
    begin
        if(alusrcE == 0)
        begin
            srcbE = writedataE;
        end
        else
        begin
            srcbE = signimmE;
        end
    end
//    mux2#(.WIDTH(32)) srcbmux(
//    .d0(writedataE),
//    .d1(signimmE),
//    .s(alusrcE),
//    .y(srcbE)
//	);

    //E阶段		
	//ALU logic
    alu alu(
    .srca(srcaE),
    .srcb(srcbE),		
    //.shamt(instrD[10:6]), //////////
    .shamt(shamtE),		
    .alucontrol(alucontrolE),
    .aluout(aluoutE)
	);
	
	//M阶段	
	
	
	//W阶段
	always_comb //resmus
	begin
	   if(memtoregW == 0)
	   begin
	       resultW = aluoutW;
	   end
	   else
	   begin
	       resultW = readdataW;
	   end
	end
//    mux2#(.WIDTH(32)) resmux(
//    .d0(aluoutW),
//    .d1(readdataW),
//    .s(memtoregW),
//    .y(resultW)
//	);
endmodule
