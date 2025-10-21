// Module called game_control that outputs the the necessary control signals
// to initialize and implement a blackjack game. Shuffles a deck, deals cards, and based
// on different inputs either hits or stands.
module game_control (
	input logic  clk, reset, start,
	input logic p_stand, p_hit, d_lt_17, p_lt_21, p_eq_21, done_shuffling,
	output logic ready, done, 
	output logic load_regs, deal_player, 
	output logic deal_dealer, compute, shuffle, reveal_card
);
	
	enum {s_idle, s_shuffle, s_player, s_done, s_compute, s_dealer} ps, ns;
	
	assign ready = ps == s_idle;
	assign done = ps == s_done; 
	assign load_regs = (ps == s_shuffle) & done_shuffling;
	assign deal_player = (ps == s_player) & p_lt_21 & ~p_stand & p_hit;
	assign deal_dealer = (ps == s_dealer) & d_lt_17;
	assign compute = (ps == s_compute);
	assign shuffle = (ps == s_shuffle);
	assign reveal_card = ((ps == s_dealer) | (ps == s_compute) | (ps == s_done) | (ps == s_idle));
	
	
	
	always_ff @(posedge clk) begin
		if(reset) begin
			ps <= s_idle;
		end else begin
			ps <= ns;
		end
	end
	
	always_comb begin
		case(ps) 
			s_idle: ns = start ? s_shuffle : s_idle;
			s_shuffle: ns = done_shuffling ? s_player : s_shuffle; 
			s_player: ns = ~p_lt_21 ? (~p_eq_21 ? s_compute : s_dealer) : (p_stand ? s_dealer : s_player);
			s_dealer: ns = d_lt_17 ? s_dealer : s_compute;
			s_compute: ns = s_done;
			s_done: ns = start ? s_done : s_idle;
		endcase
	end
	
endmodule  // game_control


  

  
