// A testbench for task3
`timescale 1 ps / 1 ps
module task3_tb();
	logic clock, wren;
	logic [4:0] rdaddress, wraddress;
	logic [2:0] data;
	logic [2:0] q;

	task3 dut(.clock, .data, .rdaddress, .wraddress, .wren, .q);
	
	
	parameter CLOCK_PERIOD=100; 
	initial begin
		clock <= 0;
		forever #(CLOCK_PERIOD/2) clock <= ~clock; // Forever toggle the clock
	end
	
	initial begin
		wren <= 0; data <= '0; wraddress = '0;
		for (int i = 0; i < 32; i++) begin
		  rdaddress <= i; @(posedge clock);
		end
		wren <= 0; rdaddress <= 5'b01000; repeat(3) @(posedge clock);
		wren <= 1; wraddress <= 5'b01000; data <= 3'b101; repeat(3) @(posedge clock);
		wren <= 1; wraddress <= 5'b00100; data <= 3'b001; repeat(3) @(posedge clock);
		wren <= 0; rdaddress <= 5'b01000; repeat(3) @(posedge clock);
		$stop;
	end
endmodule //task3_tb