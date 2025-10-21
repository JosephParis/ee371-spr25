// Module for task1_datapath that creates and outputs different datapath signals
module task1_datapath (clk, SW, A_0, A_equals_0, Load_A, right_shift_A, result_0, result_incr, init_result, result);
	input logic clk, Load_A, right_shift_A, result_0, result_incr, init_result;
	input logic [7:0] SW;
	output logic A_0, A_equals_0;
	output logic [3:0] result;

	logic [7:0] A;
	
	// Assigning outputs
	assign A_0 = A[0];
	assign A_equals_0 = (A == 0);
	
	// Logic based off of control signals
	always_ff @(posedge clk) begin
		if (Load_A) A <= SW;
		if (result_incr) result <= result+1;
		if (right_shift_A) A <= {1'b0, A[7:1]};
		if (init_result) result <= A[0];
		if (result_0) result <= 0;
	end

endmodule  // task1_datapath