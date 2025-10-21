// Module called game_datapath that takes in the the necessary control signals
// to initialize and implement a blackjack game. Shuffles a deck, deals cards, and based
// on different inputs either hits or stands.
// Has outputs of hands, scores, and the winner.
module game_datapath (
	input logic  clk, reset, 
	output logic d_lt_17, p_lt_21, p_eq_21, done_shuffling,
	input logic load_regs, deal_player, deal_dealer, compute, shuffle, ready,
	output logic [4:0] p_score, d_score,
	output logic [5:0] p_hand [0:4],
	output logic [5:0] d_hand [0:4],
	output logic [1:0] winner
);
 
	assign d_lt_17 = (d_score < 17);
	assign p_lt_21 = (p_score < 21);
	assign p_eq_21 = (p_score == 21);
	
	
	
	logic i_eq_0, k_eq_52, init_i, init_deck, randomize, shuffler_ready;
	logic load_a, load_b, store_a, store_b, decr_i;
	// For Shuffler Control: start connected directly to shuffle, and done_shuffling connected to done
	logic [2:0] p_num_cards, d_num_cards;

	logic [5:0] deck [0:51];
	
	always_ff @(posedge clk) begin
		if(load_regs) begin
			p_hand[0] <= deck[0];
			d_hand[0] <= deck[1];
			p_hand[1] <= deck[2];
			d_hand[1] <= deck[3];
			
			p_hand[2] <= 6'b0;
			p_hand[3] <= 6'b0;
			p_hand[4] <= 6'b0;

			d_hand[2] <= 6'b0;
			d_hand[3] <= 6'b0;
			d_hand[4] <= 6'b0;

			p_num_cards <= 2;
			d_num_cards <= 2;
			winner <= 2'b00;
		end
		if(deal_player) begin
			p_hand[p_num_cards] <= deck[p_num_cards + d_num_cards];
			p_num_cards <= p_num_cards + 1;
		end
		if(deal_dealer) begin
			d_hand[d_num_cards] <= deck[p_num_cards + d_num_cards];
			d_num_cards <= d_num_cards + 1;
		end
		if(compute) begin	
			if (p_score == 21 && d_score == 21) begin
			  winner <= 2'b11; // Tie ONLY if both have blackjack
			end else if (p_score > 21) begin
			  winner <= 2'b01; // Player busts → Dealer wins
			end else if (d_score > 21) begin
			  winner <= 2'b10; // Dealer busts → Player wins
			end else if (p_score > d_score) begin
			  winner <= 2'b10; // Player wins
			end else begin
			  winner <= 2'b01; // Dealer wins all ties and when d_score > p_score
			end
		end
	end
	
	
	
	// Score for Player
	blackjack_score score_keeper_p(.card0(p_hand[0][3:0]), .card1(p_hand[1][3:0]), .card2(p_hand[2][3:0]), 
		.card3(p_hand[3][3:0]), .card4(p_hand[4][3:0]), .total_score(p_score)
	);
	
	// Score for dealer
	blackjack_score score_keeper_d(.card0(d_hand[0][3:0]), .card1(d_hand[1][3:0]), .card2(d_hand[2][3:0]), 
		.card3(d_hand[3][3:0]), .card4(d_hand[4][3:0]), .total_score(d_score)
	);
	
	// Shuffler Datapath
	deck_shuffler_datapath shuffle_data(.clk, .reset, .i_eq_0, .k_eq_52, .init_i, .init_deck, .randomize, 
		.load_a, .load_b, .store_a, .store_b, .decr_i, .deck
	);
	// Shuffler Control
	deck_shuffler_control shuffle_control(.clk, .reset, .start(shuffle), .i_eq_0, .k_eq_52, .ready(shuffler_ready), .init_i, 
	.init_deck, .randomize, .load_a, .load_b, .store_a, .store_b, .decr_i, .done(done_shuffling)
	);
	
endmodule  // game_datapath