module blackjack_score (
    input  logic [3:0] card0,
    input  logic [3:0] card1,
    input  logic [3:0] card2,
    input  logic [3:0] card3,
    input  logic [3:0] card4,
    output logic [5:0] total_score  // score can go up to 31 max
);

    function automatic [4:0] card_value(input logic [3:0] card);
        case (card)
            4'd1:   card_value = 1;   // Ace as 1, upgrade later
				4'd2:   card_value = 2;
            4'd3:   card_value = 3;
            4'd4:   card_value = 4;
            4'd5:   card_value = 5;
            4'd6:   card_value = 6;
            4'd7:   card_value = 7;
            4'd8:   card_value = 8;
            4'd9:   card_value = 9;
            4'd10,
            4'd11,
            4'd12,
            4'd13:  card_value = 10;  // J, Q, K
            default: card_value = 0; // 2–10
        endcase
    endfunction

    logic [4:0] val0, val1, val2, val3, val4;
    logic [2:0] ace_count;
    logic [5:0] raw_total;

    always_comb begin
        val0 = card_value(card0);
        val1 = card_value(card1);
        val2 = card_value(card2);
        val3 = card_value(card3);
        val4 = card_value(card4);

        ace_count = 0;
        if (card0 == 4'd1) ace_count++;
        if (card1 == 4'd1) ace_count++;
        if (card2 == 4'd1) ace_count++;
        if (card3 == 4'd1) ace_count++;
        if (card4 == 4'd1) ace_count++;

        raw_total = val0 + val1 + val2 + val3 + val4;

        // Upgrade Aces from 1 to 11 as long as it doesn't bust
        total_score = raw_total;
        for (int i = 0; i < ace_count; i++) begin
            if (total_score + 10 <= 21)
                total_score += 10;
        end
		end

endmodule

/*
module blackjack_score (
    input logic clk,
    input logic reset,
    input logic add_card,             // Pulse to add card
    input logic [3:0] card_value,     // 2-10 or 11 for ace
    output logic [4:0] score,         // Max score is 21, 6 bits OK
);

  logic [4:0] total_score;
  logic [3:0] ace_count;
  
  assign score = total_score;

  always_ff @(posedge clk) begin
    if (reset) begin
      total_score <= 0;
      ace_count <= 0;
      bust <= 0;
    end else if (add_card) begin
		if(card_value==11) begin
			if(total_score + card_value > 21)begin
				total_score <= total_score + card_value - 10;
			end else begin
				total_score <= total_score + card_value;
				ace_count <= ace_count + 1;
			end
		end else begin
			if(total_score + card_value > 21 && ace_count > 0) begin
				total_score <= total_score + card_value - 10;
				ace_count <= ace_count - 1;
			end else begin
				total_score <= total_score + card_value;
			end
		end
	end
  end


endmodule
*/
