

module hellow_TB();
logic key,Reset,led,CLK;
hello_led_2 hellow_tb(.key(key),.Reset(Reset),.led(led),.CLK(CLK));

initial begin
    Reset=1;
    #27;Reset=0;
    #5;key=1;
    #500;key=0;
    end
endmodule
