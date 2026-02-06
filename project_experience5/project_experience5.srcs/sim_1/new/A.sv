

module Atb();
logic V,Y;
A A2(.V(V),.Y(Y));
initial begin
    #1;V=0;Y=0;
    #1;V=1;
    #10;V=0;
    #100;V=1;



end


endmodule
