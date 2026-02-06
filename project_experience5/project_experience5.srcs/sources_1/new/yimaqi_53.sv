

module yimaqi_53(
    input logic [1:0] A,
    output logic [3:0] Y
    );
    
    
always_comb begin
    Y[0]=1'b0;
    Y[1]=1'b0;
    Y[2]=1'b0;
    Y[3]=1'b0;
    case(A)
        2'b00:  Y[0]=1'b1;
        2'b01:  Y[1]=1'b1;
        2'b10:  Y[2]=1'b1;
        2'b11:  Y[3]=1'b1;
        default:    Y[0]=1'b0;
    endcase
end
endmodule
