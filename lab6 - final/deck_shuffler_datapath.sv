// Module: deck_shuffler
// Description: Synthesizable SystemVerilog module to
//              initialize, shuffle, and deal cards
//              for a blackjack game.

module deck_shuffler_datapath (
  input logic clk, reset, 
  output logic i_eq_0, k_eq_52,
  input logic init_i, init_deck, randomize, load_a, load_b,
  input logic store_a, store_b, decr_i,
  output logic [5:0] deck [0:51]
);

	
  logic [5:0] i, k;                 // counter
  logic [5:0] j;                 // random val
  logic [5:0] a, b;
  logic [5:0] lfsr;
  
  assign i_eq_0 = (i == 0);
  assign k_eq_52 = (k == 52);
  
  always_ff @(posedge clk) begin
		if(init_i) begin
			i <= 6'd51;
			k <= 6'd0;
		end
		if(init_deck) begin
			deck[k] <= (k % 13) + 1;//math
			k <= k + 1;
		end
		if(randomize) begin
			j <= lfsr % (i + 1);
		end
		if(load_a) begin
			a <= deck[i];
		end
		if(load_b) begin
			b <= deck[j];
		end
		if(store_a) begin
			deck[j] <= a;
		end
		if(store_b) begin
			deck[i] <= b;
		end
		if(decr_i) begin
			i <= i - 1 ;
		end
  end
	
  // be careful about reset? maybe clock is just too fast
  always_ff @(posedge clk) begin
    if (reset)
      lfsr <= 6'b1;
    else
      lfsr <= {lfsr[4:0], ~(lfsr[5] ^ lfsr[4])};
  end

endmodule