// Module called game that instantiates game_control and game_datapath
// to initialize and implement a blackjack game. Shuffles a deck, deals cards, and based
// on different inputs either hits or stands.
module game (
	input logic  clk, reset, p_stand, p_hit, start,
	output logic [4:0] p_score, d_score,
	output logic [5:0] p_hand [0:4],
	output logic [5:0] d_hand [0:4],
	output logic [1:0] winner,
	output logic ready, done, done_shuffling, reveal_card
);

logic d_lt_17, p_lt_21, p_eq_21, load_regs, deal_player, deal_dealer, compute, shuffle;

//Game Control
game_control ctrl(.clk, .reset, .start, .p_stand, .p_hit, .d_lt_17, .p_lt_21, .p_eq_21, .done_shuffling, 
	.ready, .done, .load_regs, .deal_player, .deal_dealer, .compute, .shuffle, .reveal_card
);

// Game Datapath
game_datapath data(
	.clk, .reset, 
	.d_lt_17, .p_lt_21, .p_eq_21, .done_shuffling,
	.load_regs, .deal_player, .deal_dealer, .compute, .shuffle, .ready,
	.p_score, .d_score, .p_hand, .d_hand, .winner
);

	
endmodule  // game



  

  
