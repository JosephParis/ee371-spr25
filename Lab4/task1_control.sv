// Module for task1_control that creates and outputs different control signals.
module task1_control (clk, reset, s, A_0, A_equals_0, Load_A, right_shift_A, result_0, result_incr, Done, init_result);
	input logic reset, s, clk, A_0, A_equals_0;
	output logic Load_A, right_shift_A, Done, result_0, result_incr, init_result;
	
	enum {S1, S2, S3} ps, ns;
	
	// Assigning Outputs
	assign Load_A = (ps == S1) & ~s;
	assign right_shift_A = (ps == S2);
	assign Done = (ps == S3);
	assign result_0 = (ps == S1);
	assign result_incr = (ps == S2) & ~A_equals_0 & A_0;
	assign init_result = (ps == S1) & s;
	
	always_ff @(posedge clk) begin
		if(reset)
			ps <= S1;
		else
			ps <= ns;
	end
	
	// States
	always_comb begin
		case(ps)
			S1:
				ns = s ? S2: S1;
			S2:
				ns = A_equals_0 ? S3 : S2;
			S3:
				ns = s ? S3 : S1;
		endcase
	end
	
	
	

endmodule  // task1_control