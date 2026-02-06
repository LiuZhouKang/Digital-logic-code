`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/12/25 21:31:53
// Design Name: 
// Module Name: hazard
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module hazard(input logic [4:0]rsD, rtD, rsE, rtE,
              input logic [4:0]writeregM, writeregE, writeregW,
              input logic regwriteE, regwriteM, regwriteW,
              input logic memtoregE, memtoregM,
              input logic branchD,
                            
              output logic [1:0]forwardAE, forwardBE,
              output logic forwardAD, forwardBD,
              output logic StallD, StallF, FlushE);
    
    always_comb
    begin
        if((rsE != 0) & (rsE == writeregM & regwriteM))
        begin
            forwardAE = 2'b10;
        end
        else if((rsE != 0) & (rsE == writeregW & regwriteW))
        begin
            forwardAE = 2'b01;
        end
        else
        begin
            forwardAE = 2'b00;
        end
        
        if((rtE != 0) & (rtE == writeregM & regwriteM))
        begin
            forwardBE = 2'b10;
        end
        else if((rtE != 0) & (rtE == writeregW & regwriteW))
        begin
            forwardBE = 2'b01;
        end
        else
        begin
            forwardBE = 2'b00;
        end
    end
        
    assign forwardAD = (rsD != 0) & (rsD == writeregM) & regwriteM;
    assign forwardBD = (rtD != 0) & (rtD == writeregM) & regwriteM;
    
    //assign lwstall = ((rsD == rtE) || (rtD == rtE) && memtoregE);
    assign lwstall = ((rsD == rtE) | (rtD == rtE)) & memtoregE;
    //assign lwstall = 0;    
    assign branchstall = branchD & 
                      (regwriteE & 
                      (writeregE == rsD | writeregE == rtD) |
                       memtoregM & 
                      (writeregM == rsD | writeregM == rtD));
    
    assign StallD = lwstall | branchstall;
    assign StallF = StallD;
    assign FlushE = StallD;                                                         

endmodule
