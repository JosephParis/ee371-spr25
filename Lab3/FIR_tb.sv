// Testbench for FIR filter
module FIR_tb();
	logic clk, reset;
	logic [23:0] data_in;
	logic [23:0] data_out;

	// DUT instantiation with default N=4 (override if needed)
	FIR #(3) dut(.clk, .reset, .data_in, .data_out);

	parameter CLOCK_PERIOD = 100;

	// Clock generation
	initial begin
		clk = 0;
		forever #(CLOCK_PERIOD/2) clk = ~clk;
	end

	// Stimulus
	initial begin
		// Reset pulse
		reset = 1;
		data_in = 24'd0;
		repeat(3) @(posedge clk);

		reset = 0;
		@(posedge clk);

		// Apply constant data: 0x400000 (midpoint with sign extension)
		data_in = 24'h400000;  // simulate +0.5
		repeat(10) @(posedge clk);

		// Change to a different value
		data_in = 24'h200000;  // simulate +0.25
		repeat(10) @(posedge clk);

		// Drop to zero
		data_in = 24'h000000;
		repeat(10) @(posedge clk);

		$stop;
	end

endmodule //FIR_tb
