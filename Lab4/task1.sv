// A module called task1 that takes 8 switches as an input and displays the number of 1's 
module task1(CLOCK_50, SW, KEY, HEX0, LEDR);
	input logic CLOCK_50;
	input logic [7:0] SW;
	input logic [3:0] KEY;
	output logic [6:0] HEX0;
	output logic [9:9] LEDR;
	
	logic clk, reset, s, A_0, A_equals_0, Load_A, right_shift_A, result_0, result_incr, Done, init_result;
	logic [3:0] result;
	
	assign clk = CLOCK_50;
	assign reset = ~KEY[0];
	assign s = ~KEY[3];
	assign LEDR[9] = Done;
	
	
	task1_control ctrl(.clk, .reset, .s, .A_0, .A_equals_0, .Load_A, .right_shift_A, .result_0, .result_incr, .Done, .init_result);
	
	task1_datapath datapath(.clk, .SW, .A_0, .A_equals_0, .Load_A, .right_shift_A, .result_0, .result_incr, .init_result, .result);
	
	seg7 display(.hex(result), .leds(HEX0));


endmodule //task1