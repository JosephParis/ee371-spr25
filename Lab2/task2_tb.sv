// A testbench for task2
`timescale 1 ps / 1 ps
module task2_tb();
	logic clock, wren;
	logic [4:0] address;
	logic [2:0] data;
	logic [2:0] q;
	
	task2 dut(.address, .clock, .data, .wren, .q);
	
	
	parameter CLOCK_PERIOD=100; 
	initial begin
		clock <= 0;
		forever #(CLOCK_PERIOD/2) clock <= ~clock; // Forever toggle the clock
	end
	
	initial begin
		wren <= 1; address <= 5'b01000; data <= 3'b101; repeat(3) @(posedge clock);
		wren <= 1; address <= 5'b00100; data <= 3'b001; repeat(3) @(posedge clock);
		wren <= 0; address <= 5'b01000;  repeat(3) @(posedge clock);
		$stop;
	end
endmodule //task2_tb