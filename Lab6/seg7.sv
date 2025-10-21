/* Basic 7-segment display driver for hex digits 0-F.
 * Takes 4-bit input hex and outputs 7-bit leds.
 * LED segments are active low:
 *    -0-
 *   5   1
 *    -6-
 *   4   2
 *    -3-
 */
module seg7 (hex, leds);
	input  logic [3:0] hex;
	output logic [6:0] leds;

	always_comb
		case (hex)
			//       Light: 6543210
			4'h0: leds = 7'b0001100; // P
			4'h1: leds = 7'b0100001; // d
			4'h2: leds = 7'b1111001; // i
			4'h3: leds = 7'b0101011; // n
			4'h4: leds = 7'b1100011; // u (for half of w)
			4'h5: leds = 7'b0101111; // r
			4'h6: leds = 7'b0001000; // a
			4'hA: leds = 7'b1111111;
			default: leds = 7'b1111111; // default to blank
      endcase
		
endmodule  // seg7