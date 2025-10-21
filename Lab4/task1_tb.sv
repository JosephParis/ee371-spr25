// A module called task1_tb that is a testbench for task1
module task1_tb();
	logic CLOCK_50;
	logic [7:0] SW;
	logic [3:0] KEY;
	logic [6:0] HEX0;
	logic [9:9] LEDR;
	
	
	task1 dut(.CLOCK_50, .SW, .KEY, .HEX0, .LEDR);
	
	parameter CLOCK_PERIOD=100; 
	initial begin
		CLOCK_50 <= 0;
		forever #(CLOCK_PERIOD/2) CLOCK_50 <= ~CLOCK_50; // Forever toggle the clock
	end
	
	
	initial begin
		//general test
		KEY[0] <= 0; KEY[3] <= 1;@(posedge CLOCK_50);
		KEY[0] <= 1; @(posedge CLOCK_50);
		
		SW <= 8'b11110000; @(posedge CLOCK_50);
		KEY[3] <= 0; @(posedge CLOCK_50);
		KEY[3] <= 1; @(posedge CLOCK_50);
		repeat(10) @(posedge CLOCK_50);
		@(posedge CLOCK_50);
		
		
		// test changing in the middle of the process
		KEY[0] <= 0; @(posedge CLOCK_50);
		KEY[0] <= 1; @(posedge CLOCK_50);
		
		SW <= 8'b11000000; KEY[3] <= 1; @(posedge CLOCK_50);
		KEY[3] <= 0; @(posedge CLOCK_50);
		SW <= 8'b11111111; KEY[3] <= 1; repeat(10) @(posedge CLOCK_50);
		
		// test first digit
		KEY[0] <= 0; @(posedge CLOCK_50);
		KEY[0] <= 1; @(posedge CLOCK_50);
		
		SW <= 8'b00000001; @(posedge CLOCK_50);
		KEY[3] <= 0; @(posedge CLOCK_50)
		repeat(10) @(posedge CLOCK_50);
		$stop;
	
	end


endmodule // task1_tb