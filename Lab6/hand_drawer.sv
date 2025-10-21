/* Module: hand_drawer
 * Description:
 *   Draws a 5-card poker hand with both card values (simplified lines for 1–13)
 *   and rectangular borders. Outputs line segments one at a time for VGA rendering.
 *
 * Parameters:
 *   START_Y      - Y-coordinate where the first card starts vertically
 *
 * Inputs:
 *   clk          - Pixel clock
 *   reset        - Asynchronous reset signal
 *   line_done    - Asserted for one cycle when the current line is finished
 *   start        - Begin drawing a new hand
 *   hand[0:4]    - Array of 5 cards (0 = blank, 1–13 = A to K)
 *
 * Outputs:
 *   x0, y0, x1, y1 - Coordinates for one line segment to draw
 */
module hand_drawer #(parameter START_Y = 320)(
    input  logic        clk,
    input  logic        reset,
    input  logic        line_done,
    input  logic        start,
    input  logic [5:0]  hand [0:4],
    output logic [10:0] x0, y0, x1, y1
);

    // Card and line drawing state
    logic [3:0]  line_index;      // Line within a card or border
    logic [2:0]  card_index;      // Index of card in hand
    logic        card_done;       // One card's lines are drawn
    logic        border_done;     // Border is drawn

    // Dynamic base coordinates
    logic [10:0] x_base, y_base;

    // Constants
    localparam START_X      = 60;
    localparam CARD_SPACING = 90;

    // Compute base coordinates for each card
    always_comb begin
        x_base = START_X + card_index * CARD_SPACING;
        y_base = START_Y;
    end

    // Drawing phases
    typedef enum logic {draw_card, draw_border} state_t;
    state_t state;

    // State machine to step through lines and cards
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            card_index <= 0;
            line_index <= 0;
            state      <= draw_card;
        end else if (start) begin
            card_index <= 0;
            line_index <= 0;
            state      <= draw_card;
        end else if (line_done) begin
            if (state == draw_card && card_done) begin
                state      <= draw_border;
                line_index <= 0;
            end else if (state == draw_border && border_done) begin
                if (card_index == 4) begin
                    card_index <= 0;
                    line_index <= 0;
                    state      <= draw_card;
                end else begin
                    card_index <= card_index + 1;
                    line_index <= 0;
                    state      <= draw_card;
                end
            end else begin
                line_index <= line_index + 1;
            end
        end
    end

    // Character origin position inside the card
    logic [10:0] x_char, y_char;

    always_comb begin
        // Default assignments
        card_done   = 0;
        border_done = 0;
        x0 = 0; y0 = 0; x1 = 0; y1 = 0;
        x_char = x_base + 20;
        y_char = y_base + 30;

        case (state)
            draw_card: begin
                case (hand[card_index])
                    6'd1: begin // A
                        case (line_index)
                            4'd0: begin x0 = x_char + 10; y0 = y_char;      x1 = x_char;      y1 = y_char + 40; end
                            4'd1: begin x0 = x_char + 10; y0 = y_char;      x1 = x_char + 20; y1 = y_char + 40; end
                            4'd2: begin x0 = x_char + 5;  y0 = y_char + 20; x1 = x_char + 15; y1 = y_char + 20; card_done = 1; end
                        endcase
                    end
                    6'd2: begin // 2
                        case (line_index)
                            4'd0: begin x0 = x_char;      y0 = y_char;      x1 = x_char + 20; y1 = y_char; end
                            4'd1: begin x0 = x_char + 20; y0 = y_char;      x1 = x_char + 20; y1 = y_char + 20; end
                            4'd2: begin x0 = x_char;      y0 = y_char + 20; x1 = x_char + 20; y1 = y_char + 20; end
                            4'd3: begin x0 = x_char;      y0 = y_char + 20; x1 = x_char;      y1 = y_char + 40; end
                            4'd4: begin x0 = x_char;      y0 = y_char + 40; x1 = x_char + 20; y1 = y_char + 40; card_done = 1; end
                        endcase
                    end
                    default: card_done = 1; // Cards not defined yet
                endcase
            end

            draw_border: begin
                case (line_index)
                    4'd0: begin x0 = x_base;        y0 = y_base;        x1 = x_base + 60; y1 = y_base; end
                    4'd1: begin x0 = x_base + 60;   y0 = y_base;        x1 = x_base + 60; y1 = y_base + 100; end
                    4'd2: begin x0 = x_base + 60;   y0 = y_base + 100;  x1 = x_base;      y1 = y_base + 100; end
                    4'd3: begin x0 = x_base;        y0 = y_base + 100;  x1 = x_base;      y1 = y_base; border_done = 1; end
                    default: border_done = 1;
                endcase
            end
        endcase
    end

endmodule // hand_drawer
