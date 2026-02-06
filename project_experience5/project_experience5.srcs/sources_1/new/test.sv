

module hello_led( 
    input logic key, 
    output logic led 
    ); 
    
logic CLK,flag;
always_comb
    if(key)flag=1;
    
always begin
    CLK=1;
    #5;
    CLK=0;
    #5;
    end

always @(posedge CLK) 
    if (flag==1)led = 1;
always @(negedge CLK) 
       led = 0;
endmodule 