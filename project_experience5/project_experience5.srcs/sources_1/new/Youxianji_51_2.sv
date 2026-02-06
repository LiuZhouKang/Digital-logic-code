module Youxianji_51_2(input logic [3:0] A,output logic [3:0] Y);
always_comb begin
    
    case (A)
        4'b1000:    begin Y[3]=1;Y[0]=0;Y[1]=0;Y[2]=0; end
        4'b1001:    begin Y[3]=1;Y[0]=0;Y[1]=0;Y[2]=0; end
        4'b1010:    begin Y[3]=1;Y[0]=0;Y[1]=0;Y[2]=0; end
        4'b1011:    begin Y[3]=1;Y[0]=0;Y[1]=0;Y[2]=0; end
        4'b1100:    begin Y[3]=1;Y[0]=0;Y[1]=0;Y[2]=0; end
        4'b1101:    begin Y[3]=1;Y[0]=0;Y[1]=0;Y[2]=0; end
        4'b1110:    begin Y[3]=1;Y[0]=0;Y[1]=0;Y[2]=0; end
        4'b1111:    begin Y[3]=1;Y[0]=0;Y[1]=0;Y[2]=0; end

        4'b0100:    begin Y[2]=1;Y[0]=0;Y[1]=0;Y[3]=0; end
        4'b0101:    begin Y[2]=1;Y[0]=0;Y[1]=0;Y[3]=0; end
        4'b0110:    begin Y[2]=1;Y[0]=0;Y[1]=0;Y[3]=0; end
        4'b0111:    begin Y[2]=1;Y[0]=0;Y[1]=0;Y[3]=0; end
        
        4'b0010:    begin Y[1]=1;Y[0]=0;Y[2]=0;Y[3]=0; end
        4'b0011:    begin Y[1]=1;Y[0]=0;Y[2]=0;Y[3]=0; end
        
        4'b0001:    begin Y[0]=1;Y[1]=0;Y[2]=0;Y[3]=0; end
        default:    begin Y[0]=0;Y[1]=0;Y[2]=0;Y[3]=0; end
    endcase
end

endmodule
