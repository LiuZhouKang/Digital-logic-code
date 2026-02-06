

module hello_led_2( 
    input logic key, Reset,CLK,
    output logic led 
    ); 
logic [34:0] p;
always_ff @(posedge CLK) begin
    if (Reset) begin
        p <=0;
        led <= 1; // 重置LED状态为1
    end else if (key) begin
        led <= p[34]; // 切换LED状态
    end else begin
        led <= 0; // 否则关闭LED
    end
     p <= p+343;
end

endmodule