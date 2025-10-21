// Module: deck_shuffler
// Description: Synthesizable SystemVerilog module to
//              initialize, shuffle, and deal cards
//              for a blackjack game.

module deck_shuffler_control (
  input logic clk, reset, start, i_eq_0, k_eq_52,
  output logic ready, init_i, init_deck, randomize, load_a, load_b, 
  output logic store_a, store_b, decr_i, done
);
  
  enum {s_idle, s_init, s_rand_a, s_b, s_swap1, s_swap2, s_decr, s_done} ps, ns;
  
  assign ready = (ps == s_idle);
  assign init_i = (ps == s_idle) & start;
  assign randomize = (ps == s_rand_a);
  assign load_a = (ps == s_rand_a);
  assign load_b = (ps == s_b);
  assign store_a = (ps == s_swap1);
  assign store_b = (ps == s_swap2);
  assign decr_i = (ps == s_decr);
  assign done = (ps == s_done);
  assign init_deck = (ps == s_init);

	always_ff @(posedge clk) begin
		if(reset) begin
			ps <= s_idle;
		end else begin
			ps <= ns;
		end
	end

	always_comb begin
		case(ps)
			s_idle: ns = start ? s_init : s_idle;
			s_init: ns = k_eq_52 ? s_rand_a : s_init;
			s_rand_a: ns = s_b;
			s_b: ns = s_swap1;
			s_swap1: ns = s_swap2;
			s_swap2: ns = s_decr;
			s_decr: ns = i_eq_0 ? s_done : s_rand_a;
			s_done: ns = s_idle;
		endcase
	end

endmodule