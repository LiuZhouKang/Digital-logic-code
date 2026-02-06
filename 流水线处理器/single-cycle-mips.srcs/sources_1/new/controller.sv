module controller(input logic[5:0]op,                                    
                  input logic[5:0]funct,                  
                  input logic [5:0]opcode,
                  
                  input clk, reset, 
                                                                                  
                  input logic zeroM,                                    
                  output logic memtoregE,//
                  output logic memwriteE,//           
                                  
                  output logic alusrcE,//
                  output logic regdstE,//
                  output logic regwriteE,//                                    
                  output logic sign_zeroD, //                                 
                  output logic[3:0]alucontrolE,//
                  
                  output logic regwriteM,//
                  output logic memtoregM,//
                  output logic memwriteM,//                
                  output logic pcsrcM,
                  
                  output logic regwriteW,//
                  output logic memtoregW,   //
                  output logic jumpW                          
                  );
	logic [1:0] aluop;
	
	logic regwriteD,regdstD,alusrcD,branchD,memwriteD,memtoregD,jumpD;
	logic [3:0]alucontrolD;
	
	logic jumpE, jumpM;
	logic branchE, branchM;
	
	maindec md(
		.op(op),			
		.memtoregD(memtoregD),
		.memwriteD(memwriteD),
		.branchD(branchD),
		.alusrcD(alusrcD),
		.regdstD(regdstD),
		.regwriteD(regwriteD),		
		.sign_zeroD(sign_zeroD),		
		.jumpD(jumpD),
		.aluop(aluop)
	);
	
	aludec ad(
		.funct(funct),		
		.opcode(opcode),		
		.aluop(aluop),
		.alucontrolD(alucontrolD)
	);
	
	always_ff@(posedge clk)
	begin
        if(reset)
        begin
            regwriteE <= 0;
            regdstE <= 0;
            alusrcE <= 0;
            branchE <= 0;
            memwriteE <= 0;
            memtoregE <= 0;
            jumpE <= 0;       ///    
            //sign_zeroE <= 0;
            alucontrolE <= 0;
        end
        else
        begin
            regwriteE <= regwriteD;
            regdstE <= regdstD;
            alusrcE <= alusrcD;
            branchE <= branchD;
            memwriteE <= memwriteD;          
            memtoregE <= memtoregD;
            jumpE <= jumpD; ///
            //sign_zeroE <= sign_zeroD;
            alucontrolE <= alucontrolD;
        end
	end
	
	always_ff@(posedge clk)
	begin
        if(reset)
        begin
            regwriteM <= 0;                        
            branchM <= 0;
            memwriteM <= 0;
            memtoregM <= 0;
            jumpM <= 0;                              
        end
        else
        begin
            regwriteM <= regwriteE;                       
            branchM <= branchE;
            memwriteM <= memwriteE;          
            memtoregM <= memtoregE;
            jumpM <= jumpE;
        end
	end
	
	always_ff@(posedge clk)
	begin
	   if(reset)
	   begin
	       regwriteW <= 0;
	       memtoregW <= 0;
	       jumpW <= 0;
	   end
	   else
	   begin
	       regwriteW <= regwriteM;
	       memtoregW <= memtoregM;
	       jumpW <= jumpM;
	   end	
	end
			
	assign pcsrcM = branchM&zeroM;
endmodule
