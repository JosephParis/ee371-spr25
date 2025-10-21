/* Top level module of the FPGA that takes the onboard resources 
 * as input and outputs the lines drawn from the VGA port.
 *
 * Inputs:
 *   KEY            - On board keys of the FPGA
 *   SW             - On board switches of the FPGA
 *   CLOCK_50       - On board 50 MHz clock of the FPGA
 *
 * Outputs:
 *   HEX            - On board 7 segment displays of the FPGA
 *   LEDR           - On board LEDs of the FPGA
 *   VGA_R          - Red data of the VGA connection
 *   VGA_G          - Green data of the VGA connection
 *   VGA_B          - Blue data of the VGA connection
 *   VGA_BLANK_N    - Blanking interval of the VGA connection
 *   VGA_CLK        - VGA's clock signal
 *   VGA_HS         - Horizontal Sync of the VGA connection
 *   VGA_SYNC_N     - Enable signal for the sync of the VGA connection
 *   VGA_VS         - Vertical Sync of the VGA connection
 */
module DE1_SoC (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, LEDR, SW, CLOCK_50, 
	VGA_R, VGA_G, VGA_B, VGA_BLANK_N, VGA_CLK, VGA_HS, VGA_SYNC_N, VGA_VS);
	
	output logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
	output logic [9:0] LEDR;
	input logic [3:0] KEY;
	input logic [9:0] SW;
	input CLOCK_50;
	output [7:0] VGA_R;
	output [7:0] VGA_G;
	output [7:0] VGA_B;
	output VGA_BLANK_N;
	output VGA_CLK;
	output VGA_HS;
	output VGA_SYNC_N;
	output VGA_VS;

	assign LEDR[8:0] = 1'b0;
	
	logic [10:0] x0, y0, x1, y1, x, y;
	logic color;
	
	VGA_framebuffer fb (
		.clk50			(CLOCK_50), 
		.reset			(1'b0), 
		.x, 
		.y,
		.pixel_color	(color), 
		.pixel_write	(1'b1),
		.VGA_R, 
		.VGA_G, 
		.VGA_B, 
		.VGA_CLK, 
		.VGA_HS, 
		.VGA_VS,
		.VGA_BLANK_n	(VGA_BLANK_N), 
		.VGA_SYNC_n		(VGA_SYNC_N));
					

	logic [31:0] divided_clocks;
	logic slow_clk;

	assign slow_clk = divided_clocks[20]; // ~1Hz

	clock_divider div(.clock(CLOCK_50), .divided_clocks(divided_clocks));

	logic p_stand, p_hit, start, reveal_start;
	logic [4:0] p_score, d_score;
	logic [5:0] p_hand [0:4];
	logic [5:0] d_hand [0:4];
	logic [5:0] d_hand_draw [0:4];
	logic [1:0] winner;
	logic ready, done, reset, blackjack_done, done_shuffling, reveal_card;
	logic erase;
	
	assign p_stand = ~KEY[1];
	assign reset = SW[9];
	assign start = ~KEY[3];
	assign erase = SW[8];
	
	// input ctrl, making sure clicking KEY[2] only triggers p_hit once
	logic key2_prev;
	assign p_hit = (key2_prev == 1'b1) && (KEY[2] == 1'b0);

	always_ff @(posedge CLOCK_50) begin
		if (reset)
			key2_prev <= 1'b1;  // buttons are pulled high when not pressed
		else
			key2_prev <= KEY[2];
	end

	// Instantiates a game of blackjack, contains all the game logic 
	game blackjack(
		.clk(CLOCK_50), .reset, .p_stand, .p_hit, .start,
		.p_score, .d_score,
		.p_hand,
		.d_hand,
		.winner,
		.ready, .done(blackjack_done), .done_shuffling, .reveal_card
	);

	// line drawing logic
	line_drawer_save lines (.clk(CLOCK_50), .reset(1'b0), .x0, .y0, .x1, .y1, .x, .y, .done);

	logic [10:0] x0_p, y0_p, x1_p, y1_p, x0_d, y0_d, x1_d, y1_d;
	logic [3:0] index;
	
	// used for switching between drawing the dealer's or player's cards periodically
	always_ff @(posedge slow_clk) begin
		if (erase)
			color <= 0;
		else
			color <= 1;

		if (index == 15)
			index <= 4'b0;
		else
			index <= index + 1;
	end

	assign x0 = ((index % 2) == 0) ? x0_p : x0_d;
	assign x1 = ((index % 2) == 0) ? x1_p : x1_d;
	assign y0 = ((index % 2) == 0) ? y0_p : y0_d;
	assign y1 = ((index % 2) == 0) ? y1_p : y1_d;

	// Dealer's hand: show only first card unless reveal_card is high
	always_comb begin
		d_hand_draw[0] = d_hand[0];

		if (reveal_card) begin
			d_hand_draw[1] = d_hand[1];
			d_hand_draw[2] = d_hand[2];
			d_hand_draw[3] = d_hand[3];
			d_hand_draw[4] = d_hand[4];
		end else begin
			d_hand_draw[1] = 6'b0;
			d_hand_draw[2] = 6'b0;
			d_hand_draw[3] = 6'b0;
			d_hand_draw[4] = 6'b0;
		end
	end

	assign reveal_start = (start | reveal_card);

	// Player hand drawer
	hand_drawer #(.START_Y(320)) p_drawer (
		.clk(CLOCK_50), .reset, .line_done(done), .start,
		.hand(p_hand), .x0(x0_p), .y0(y0_p), .x1(x1_p), .y1(y1_p)
	); 

	// Dealer hand drawer
	hand_drawer #(.START_Y(60)) d_drawer (
		.clk(CLOCK_50), .reset, .line_done(done), .start,
		.hand(d_hand_draw), .x0(x0_d), .y0(y0_d), .x1(x1_d), .y1(y1_d)
	); 
	
	// Winner output on Hex display
	logic [4:0] hex0_in, hex1_in, hex2_in, hex3_in, hex4_in, hex5_in;

	assign hex5_in = (winner == 2'b10) ? 4'h0 : ((winner == 2'b01) ? 4'h1 : ((winner == 2'b11) ? 4'hA : 4'hA));
	assign hex4_in = (winner == 2'b10) ? 4'hA : ((winner == 2'b01) ? 4'hA : ((winner == 2'b11) ? 4'h1 : 4'hA));
	assign hex3_in = (winner == 2'b10) ? 4'h4 : ((winner == 2'b01) ? 4'h4 : ((winner == 2'b11) ? 4'h5 : 4'hA));
	assign hex2_in = (winner == 2'b10) ? 4'h4 : ((winner == 2'b01) ? 4'h4 : ((winner == 2'b11) ? 4'h6 : 4'hA));
	assign hex1_in = (winner == 2'b10) ? 4'h2 : ((winner == 2'b01) ? 4'h2 : ((winner == 2'b11) ? 4'h4 : 4'hA));
	assign hex0_in = (winner == 2'b10) ? 4'h3 : ((winner == 2'b01) ? 4'h3 : ((winner == 2'b11) ? 4'h4 : 4'hA));

	seg7 hex5(.hex(hex5_in), .leds(HEX5));
	seg7 hex4(.hex(hex4_in), .leds(HEX4));
	seg7 hex3(.hex(hex3_in), .leds(HEX3));
	seg7 hex2(.hex(hex2_in), .leds(HEX2));
	seg7 hex1(.hex(hex1_in), .leds(HEX1));
	seg7 hex0(.hex(hex0_in), .leds(HEX0));

endmodule  // DE1_SoC
