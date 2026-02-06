module signext(input logic[15:0]a,
                input logic sign_zero,
               output logic[31:0]y);
    always_comb
    begin
        if(sign_zero == 0) y = {{16{a[15]}},a};
        else if(sign_zero == 1) y = {16'b0,a};
    end          
endmodule
