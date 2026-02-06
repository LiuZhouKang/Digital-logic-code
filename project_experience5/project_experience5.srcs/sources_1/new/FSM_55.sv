
/*L 00 green , 01 red, 10 yellow*/
module FSM_55(
    input logic Reset,TA,TB,CLK,
    output logic [1:0] LA,LB
    );
typedef enum logic [2:0] {S0, S1, S2, S3} State;
State Next_State,Cur_State;

//typedef enum logic [2:0] {green, red, yellow} Color;


    
always_ff @(posedge CLK)
    begin
    if(Reset) Next_State<=S0;
    else 
        case(Cur_State)
            S0:  begin if(TA) Next_State<=S0; 
                            else Next_State<=S1; end
            S1:  Next_State<=S2; 
            S2:  begin if(TB) Next_State<=S2;  
                            else Next_State<=S3;  end
            S3:  Next_State<=S0; 
            default:   Next_State<=S0; 
        endcase 
    end

assign Cur_State=Next_State;

always_comb 
    case(Cur_State)
        S0:  begin LA=2'b00; LB=2'b01; end
        S1:  begin LA=2'b10; LB=2'b01; end
        S2:  begin LA=2'b01; LB=2'b00; end
        S3:  begin LA=2'b01; LB=2'b10; end
        default:    begin LA=2'b00; LB=2'b01; end
   endcase 
   
endmodule
