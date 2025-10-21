// Module called topLevel that instantiates an instance of task1 and task2
// Provides functionality allowing the user to switch between the different tasks
module topLevel(CLOCK_50, SW, KEY, HEX0, HEX1, LEDR);
	input logic CLOCK_50;
	input logic [9:0] SW;
	input logic [3:0] KEY;
	output logic [6:0] HEX0, HEX1;
	output logic [9:0] LEDR;
	
	// Outputs of each task
	logic [6:0] hex0_task1, hex0_task2, hex1_task2;
	logic [9:0] ledr_task1, ledr_task2;
	
	task1 t1(.CLOCK_50, .SW(SW[7:0]), .KEY, .HEX0(hex0_task1), .LEDR(ledr_task1));
	task2 t2(.CLOCK_50, .SW(SW[7:0]), .KEY, .HEX0(hex0_task2), .HEX1(hex1_task2), .LEDR(ledr_task2));
	
	assign HEX0 = SW[9] ? hex0_task2 : hex0_task1;
	assign HEX1 = SW[9] ? hex1_task2 : 7'b1111111;
	assign LEDR = SW[9] ? ledr_task2 : ledr_task1;

endmodule // topLevel