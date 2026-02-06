

module DFF_54
#(parameter width=8) (
    input logic [width-1:0] D,
    input logic Reset,CLK,
    output logic [width-1:0] Q
    );
    
    
always_ff @(posedge CLK) begin

    if(~Reset) Q<='0;
    else Q<=D;
end    
endmodule
