module task2_control(clk, reset, s, ready, done, low_greater_high, mid_equals_a, mid_less_a, load_a, load_regs, search_high, search_low, success, set_mid);
	input logic clk, reset, s;
	input logic	low_greater_high, mid_equals_a, mid_less_a;
	output logic ready, done;
	output logic load_a, load_regs, search_high, search_low, success, set_mid;
	
	enum {S_idle, S_mid, S_done, S_hold} ps, ns;
	
	assign ready = (ps == S_idle);
	assign done = (ps == S_done);
	assign load_a = (ps == S_idle) & ~s;
	assign load_regs = (ps == S_idle) & s;
	assign search_high = (ps == S_hold) & ~low_greater_high & ~mid_equals_a & mid_less_a;
	assign search_low = (ps == S_hold) & ~low_greater_high & ~mid_equals_a & ~mid_less_a;
	assign success = (ps == S_mid) & mid_equals_a;
	assign set_mid = (ps == S_mid);
	
	
	always_ff @(posedge clk) begin
		if(reset) ps <= S_idle;
		else ps <= ns;
	end
	
	always_comb begin
		case(ps)
			S_idle: ns = s ? S_mid : S_idle;
			S_mid: ns = (low_greater_high | mid_equals_a) ? S_done : S_hold;
			S_done: ns = s ? S_done : S_idle;
			S_hold: ns = S_mid;
		endcase
	end
	

endmodule //task2_control