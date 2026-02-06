
/* A 00为0.5， 01为1，10为2 */
/* m 00为0， 01 为0.5， 10为1， 11为1.5 */
module sale_56(
    input logic CLK,Reset,
    input logic [1:0] A,
    output logic [1:0] m
    );
typedef enum logic [3:0] {m00, m05, m10, m15, m20} money;
typedef enum logic [3:0] {S0, S1, S2, S3, S4, S5, S6} State;
State Cur_State,Next_State;
money Cur_money,Out_money;
//产生CLK
always_comb
    case(A)
        2'b00:  Cur_money=m05;
        2'b01:  Cur_money=m10;
        2'b10:  Cur_money=m20;
        default  Cur_money=m05;
    endcase
    
    
always_ff @(posedge CLK)
    begin
    if(Reset) begin Next_State<=S0;Out_money<=m00;end
    else 
        case(Cur_State)
            S0:  begin if(Cur_money==m05) begin Next_State<=S1; Out_money<=m00; end
                      else if (Cur_money==m10) begin Next_State<=S2; Out_money<=m00; end
                      else if (Cur_money==m20) begin Next_State<=S4; Out_money<=m00; end 
                 end
            S1:  begin if(Cur_money==m05) begin Next_State<=S2; Out_money<=m00; end
                      else if (Cur_money==m10) begin Next_State<=S3; Out_money<=m00; end
                      else if (Cur_money==m20) begin Next_State<=S0; Out_money<=m00; end 
                 end
            S2:  begin if(Cur_money==m05) begin Next_State<=S3; Out_money<=m00; end
                      else if (Cur_money==m10) begin Next_State<=S4; Out_money<=m00; end
                      else if (Cur_money==m20) begin Next_State<=S0; Out_money<=m05; end 
                 end
            S3:  begin if(Cur_money==m05) begin Next_State<=S4; Out_money<=m00; end
                      else if (Cur_money==m10) begin Next_State<=S0; Out_money<=m00; end
                      else if (Cur_money==m20) begin Next_State<=S0; Out_money<=m10; end 
                 end
            S4:  begin if(Cur_money==m05) begin Next_State<=S0; Out_money<=m00; end
                      else if (Cur_money==m10) begin Next_State<=S0; Out_money<=m05; end
                      else if (Cur_money==m20) begin Next_State<=S0; Out_money<=m15; end 
                 end
            default:   begin Next_State<=S0; Out_money<=m00; end
        endcase 
    end
    
assign Cur_State=Next_State;

always_comb
    case(Out_money)
        m00:  m=2'b00;
        m05:  m=2'b01;
        m10:  m=2'b10;
        m15:  m=2'b11;
        default:    m=2'b00;
    endcase
    
endmodule
