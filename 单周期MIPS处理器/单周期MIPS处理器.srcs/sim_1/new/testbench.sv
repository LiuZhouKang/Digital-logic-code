module testbench();
	logic clk;
	logic reset;
	logic success_led;
	logic fail_led;
	// instantiate device to be tested
	top dut(
		.clk(clk),
		.reset(reset),
		.success_led(success_led),
		.fail_led(fail_led)
	);
	
	// initialize test
	initial
	begin
		reset = 1;
		#22;
		reset = 0;
	end
	
	// generate clock to sequence tests
	always
	begin
	clk = 1;
	#5;
	clk = 0;
	#5;
	end
	
	// check results
	always@(posedge clk)
	begin
		if (success_led)
		begin
			$display("Simulation succeeded");
			$stop;
		end
		if (fail_led)
		begin
			$display("Simulation failed");
			$stop;
		end
	end
endmodule
