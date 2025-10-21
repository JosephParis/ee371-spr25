// A module called task2_tb that is a testbench for task2
`timescale 1 ps / 1 ps
module task2_tb();
	logic CLOCK_50;
	logic [7:0] SW;
	logic [3:0] KEY;
	logic [6:0] HEX0, HEX1;
	logic [9:0] LEDR;
	
	task2 dut(.CLOCK_50, .SW, .KEY, .HEX0, .HEX1, .LEDR);
	
	parameter CLOCK_PERIOD=100; 
	initial begin
		CLOCK_50 <= 0;
		forever #(CLOCK_PERIOD/2) CLOCK_50 <= ~CLOCK_50; // Forever toggle the clock
	end
	
	
	initial begin
		//5
		KEY[0] <= 0; KEY[3] <= 1; @(posedge CLOCK_50);
		KEY[0] <= 1; @(posedge CLOCK_50);
		
		SW <= 8'b00000101; @(posedge CLOCK_50); //5
		KEY[3] <= 0; @(posedge CLOCK_50); 
		
		repeat(20) @(posedge CLOCK_50);
		
		
		//100
		KEY[0] <= 0; KEY[3] <= 1; @(posedge CLOCK_50);
		KEY[0] <= 1; @(posedge CLOCK_50);
		
		SW <= 8'b01100100; @(posedge CLOCK_50); //100
		KEY[3] <= 0; @(posedge CLOCK_50); 
		
		repeat(20) @(posedge CLOCK_50);
		
		//12
		KEY[0] <= 0; KEY[3] <= 1; @(posedge CLOCK_50);
		KEY[0] <= 1; @(posedge CLOCK_50);
		
		SW <= 8'b00001100; @(posedge CLOCK_50); //12
		KEY[3] <= 0; @(posedge CLOCK_50); 
		
		repeat(20) @(posedge CLOCK_50);
		
		$stop;
	end
endmodule //task2