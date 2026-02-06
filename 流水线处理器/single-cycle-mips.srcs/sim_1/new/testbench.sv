module testbench();
	logic clk;
	logic reset;
	
	logic s;
	
	logic success_led;
	logic fail_led;
	
	logic [10:0]display_out;
	// instantiate device to be tested
	top dut(
		.clk(clk),
		.reset(reset),		
		.s(s),		
		.success_led(success_led),
		.fail_led(fail_led),
		.display_out(display_out)
	);
	
	// initialize test
	initial
	begin
		reset = 1;
		s = 0;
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
