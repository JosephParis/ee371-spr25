module hand_drawer #(parameter START_Y = 320)(
	input logic clk, reset, line_done, start,
	input logic [5:0] hand [0:4],
	output  logic [10:0] x0, y0, x1, y1
); 
	
	logic [3:0] line_index, card_index, border_index;
	
	logic card_done, border_done;
	
	logic [10:0] x_base, y_base;

	
	parameter START_X = 60;
   parameter CARD_SPACING = 90;

    // Compute base x/y for current card
    always_comb begin
        x_base = START_X + card_index * CARD_SPACING;
        y_base = START_Y;
    end
	
	enum {draw_card, draw_border} state;

	always_ff @(posedge clk) begin
			  if (start) begin
					card_index <= 0;
					line_index <= 0;
					state <= draw_card;
			  end else if (line_done) begin
					if (state == draw_card && card_done) begin
						 state <= draw_border;
						 line_index <= 0;
						 if(card_index == 4) begin
							card_index <= 0;
						 end else begin
							card_index <= card_index + 1;
						 end
					end else if (state == draw_border && border_done) begin
						 state <= draw_card;
						 if(card_index == 4) begin
							card_index <= 0;
						 end else begin
							card_index <= card_index + 1;
						 end
						 line_index <= 0;
					end else begin
						state <= state;
						line_index <= line_index + 1;
						card_index <= card_index;
					end
			  end
		 end



	logic [9:0] x_char, y_char;
	
	
	always_comb begin
    card_done = 0;
    border_done = 0;
    x0 = 0;
    y0 = 0;
    x1 = 0;
    y1 = 0;
    x_char = x_base + 20;
    y_char = y_base + 30;

    case(state)
        draw_card: begin
            case (hand[card_index])
                6'd1: begin // A
                    case(line_index)
                        4'd0: begin x0 = x_char + 10; y0 = y_char;      x1 = x_char;      y1 = y_char + 40; end
                        4'd1: begin x0 = x_char + 10; y0 = y_char;      x1 = x_char + 20; y1 = y_char + 40; end
                        4'd2: begin x0 = x_char + 5;  y0 = y_char + 20; x1 = x_char + 15; y1 = y_char + 20; card_done = 1; end
                    endcase
                end
                6'd2: begin // 2
                    case(line_index)
                        4'd0: begin x0 = x_char;      y0 = y_char;      x1 = x_char + 20; y1 = y_char; end
                        4'd1: begin x0 = x_char + 20; y0 = y_char;      x1 = x_char + 20; y1 = y_char + 20; end
                        4'd2: begin x0 = x_char;      y0 = y_char + 20; x1 = x_char + 20; y1 = y_char + 20; end
                        4'd3: begin x0 = x_char;      y0 = y_char + 20; x1 = x_char;      y1 = y_char + 40; end
                        4'd4: begin x0 = x_char;      y0 = y_char + 40; x1 = x_char + 20; y1 = y_char + 40; card_done = 1; end
                    endcase
                end
                6'd3: begin // 3
                    case(line_index)
                        4'd0: begin x0 = x_char; y0 = y_char;      x1 = x_char + 20; y1 = y_char; end
                        4'd1: begin x0 = x_char; y0 = y_char + 20; x1 = x_char + 20; y1 = y_char + 20; end
                        4'd2: begin x0 = x_char; y0 = y_char + 40; x1 = x_char + 20; y1 = y_char + 40; end
                        4'd3: begin x0 = x_char + 20; y0 = y_char; x1 = x_char + 20; y1 = y_char + 40; card_done = 1; end
                    endcase
                end
                6'd4: begin // 4
                    case(line_index)
                        4'd0: begin x0 = x_char;      y0 = y_char;      x1 = x_char;      y1 = y_char + 20; end
                        4'd1: begin x0 = x_char;      y0 = y_char + 20; x1 = x_char + 20; y1 = y_char + 20; end
                        4'd2: begin x0 = x_char + 20; y0 = y_char;      x1 = x_char + 20; y1 = y_char + 40;  card_done = 1; end
                    endcase
                end
                6'd5: begin // 5
                    case(line_index)
                        4'd0: begin x0 = x_char; y0 = y_char; x1 = x_char + 20; y1 = y_char; end
                        4'd1: begin x0 = x_char; y0 = y_char; x1 = x_char; y1 = y_char + 20; end
                        4'd2: begin x0 = x_char; y0 = y_char + 20; x1 = x_char + 20; y1 = y_char + 20; end
                        4'd3: begin x0 = x_char + 20; y0 = y_char + 20; x1 = x_char + 20; y1 = y_char + 40; end
                        4'd4: begin x0 = x_char; y0 = y_char + 40; x1 = x_char + 20; y1 = y_char + 40; card_done = 1; end
                    endcase
                end
                6'd6: begin // 6
                    case(line_index)
                        4'd0: begin x0 = x_char; y0 = y_char; x1 = x_char; y1 = y_char + 40; end
                        4'd1: begin x0 = x_char; y0 = y_char + 20; x1 = x_char + 20; y1 = y_char + 20; end
                        4'd2: begin x0 = x_char; y0 = y_char + 40; x1 = x_char + 20; y1 = y_char + 40; end
                        4'd3: begin x0 = x_char + 20; y0 = y_char + 20; x1 = x_char + 20; y1 = y_char + 40; end
                        4'd4: begin x0 = x_char; y0 = y_char; x1 = x_char + 20; y1 = y_char; card_done = 1; end
                    endcase
                end
                6'd7: begin // 7
                    case(line_index)
                        4'd0: begin x0 = x_char; y0 = y_char; x1 = x_char + 20; y1 = y_char; end
                        4'd1: begin x0 = x_char + 20; y0 = y_char; x1 = x_char + 10; y1 = y_char + 20; end
                        4'd2: begin x0 = x_char + 10; y0 = y_char + 20; x1 = x_char + 10; y1 = y_char + 40; card_done = 1; end
                    endcase
                end
                6'd8: begin // 8
                    case(line_index)
                        4'd0: begin x0 = x_char; y0 = y_char; x1 = x_char + 20; y1 = y_char; end
                        4'd1: begin x0 = x_char; y0 = y_char + 20; x1 = x_char + 20; y1 = y_char + 20; end
                        4'd2: begin x0 = x_char; y0 = y_char + 40; x1 = x_char + 20; y1 = y_char + 40; end
                        4'd3: begin x0 = x_char; y0 = y_char; x1 = x_char; y1 = y_char + 40; end
                        4'd4: begin x0 = x_char + 20; y0 = y_char; x1 = x_char + 20; y1 = y_char + 40; card_done = 1; end
                    endcase
                end
                6'd9: begin // 9
                    case(line_index)
                        4'd0: begin x0 = x_char; y0 = y_char; x1 = x_char + 20; y1 = y_char; end
                        4'd1: begin x0 = x_char + 20; y0 = y_char; x1 = x_char + 20; y1 = y_char + 40; end
                        4'd2: begin x0 = x_char; y0 = y_char + 20; x1 = x_char + 20; y1 = y_char + 20; end
                        4'd3: begin x0 = x_char; y0 = y_char + 40; x1 = x_char + 20; y1 = y_char + 40; end
                        4'd4: begin x0 = x_char; y0 = y_char; x1 = x_char; y1 = y_char + 20; card_done = 1; end
                    endcase
                end
                6'd10: begin // 10
                    case(line_index)
                        4'd0: begin x0 = x_char;      y0 = y_char; x1 = x_char;      y1 = y_char + 40; end
                        4'd1: begin x0 = x_char + 10; y0 = y_char; x1 = x_char + 20; y1 = y_char; end
                        4'd2: begin x0 = x_char + 10; y0 = y_char + 40; x1 = x_char + 20; y1 = y_char + 40; end
                        4'd3: begin x0 = x_char + 10; y0 = y_char; x1 = x_char + 10; y1 = y_char + 40; end
								4'd4: begin x0 = x_char + 20; y0 = y_char; x1 = x_char + 20; y1 = y_char + 40; card_done = 1; end
                    endcase
                end
                6'd11: begin // J
                    case(line_index)
                        4'd0: begin x0 = x_char + 10; y0 = y_char; x1 = x_char + 10; y1 = y_char + 40; end
                        4'd1: begin x0 = x_char;      y0 = y_char + 40; x1 = x_char + 10; y1 = y_char + 40; end
                        4'd2: begin x0 = x_char;      y0 = y_char + 20; x1 = x_char;      y1 = y_char + 40; card_done = 1; end
                    endcase
                end
                6'd12: begin // Q
                    case(line_index)
                        4'd0: begin x0 = x_char; y0 = y_char; x1 = x_char + 20; y1 = y_char; end
                        4'd1: begin x0 = x_char; y0 = y_char; x1 = x_char; y1 = y_char + 40; end
                        4'd2: begin x0 = x_char + 20; y0 = y_char; x1 = x_char + 20; y1 = y_char + 40; end
                        4'd3: begin x0 = x_char; y0 = y_char + 40; x1 = x_char + 20; y1 = y_char + 40; end
                        4'd4: begin x0 = x_char + 10; y0 = y_char + 30; x1 = x_char + 20; y1 = y_char + 40; card_done = 1; end
                    endcase
                end
                6'd13: begin // K
                    case(line_index)
                        4'd0: begin x0 = x_char; y0 = y_char; x1 = x_char; y1 = y_char + 40; end
                        4'd1: begin x0 = x_char; y0 = y_char + 20; x1 = x_char + 20; y1 = y_char; end
                        4'd2: begin x0 = x_char; y0 = y_char + 20; x1 = x_char + 20; y1 = y_char + 40; card_done = 1; end
                    endcase
                end
                default: card_done = 1;
            endcase
        end

        draw_border: begin
            case (line_index)
                4'd0: begin x0 = x_base;      y0 = y_base;      x1 = x_base + 60; y1 = y_base; end
                4'd1: begin x0 = x_base + 60; y0 = y_base;      x1 = x_base + 60; y1 = y_base + 100; end
                4'd2: begin x0 = x_base + 60; y0 = y_base + 100; x1 = x_base;      y1 = y_base + 100; end
                4'd3: begin x0 = x_base;      y0 = y_base + 100; x1 = x_base;      y1 = y_base; border_done = 1; end
                default: border_done = 1;
            endcase
        end
    endcase
end


endmodule