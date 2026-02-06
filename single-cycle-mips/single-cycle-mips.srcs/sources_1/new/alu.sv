module alu(input logic [31:0] srca,
           input logic [31:0] srcb,           
           input logic [4:0] shamt,   
           input logic [3:0] alucontrol,
           output logic [31:0] aluout,
           output logic zero);

	always_comb
		case (alucontrol)
		    4'b0000: aluout = srca + srcb; //add
		    4'b0001: aluout = srca - srcb; //sub
		    4'b0010: aluout = srca & srcb; //and / andi
		    4'b0011: aluout = srca | srcb; //or / ori
		    4'b0100: aluout = (srca < srcb) ? 32'd1 : 32'd0; //slt
		    4'b0101: aluout = srca ^ srcb; //xor
		    4'b0110: aluout = srcb << shamt; //sll
		    4'b0111: aluout = srcb >> shamt; //srl
		    4'b1000: aluout = srcb >>> shamt; //sra		   
		    4'b1010: aluout = (srca != srcb) ? 32'd0 : 32'd1; //bne
		    4'b1011: aluout = {{srcb[15:0]}, 16'b0}; //lui		 
			default: aluout = 32'b0;
		endcase

	assign zero = (aluout == 32'b0);

endmodule
