// Module for a 5bit counter that increases by 1 about every second
// Takes two inputs clk and reset and one output count
module one_sec_counter #(
    parameter CLOCK_FREQ_HZ = 50_000_000 // default: 50 MHz
) (clk, reset, count);
	input  logic clk;
   input  logic reset;
   output logic [4:0] count;
	
	 // Calculate number of clock cycles in 1 second
	 localparam integer MAX_COUNT = CLOCK_FREQ_HZ - 1;

	 // Clock divider counter
	 logic [$clog2(CLOCK_FREQ_HZ)-1:0] clk_div_counter;
	 logic tick_1s;

	 // 1-second tick generator
	 always_ff @(posedge clk) begin
		  if (reset) begin
				clk_div_counter <= 0;
				tick_1s <= 0;
		  end else if (clk_div_counter == MAX_COUNT) begin
				clk_div_counter <= 0;
				tick_1s <= 1;
		  end else begin
				clk_div_counter <= clk_div_counter + 1;
				tick_1s <= 0;
		  end
	 end

	 // 5-bit counter that increments every second
	 always_ff @(posedge clk) begin
		  if (reset)
				count <= 5'd0;
		  else if (tick_1s)
				count <= count + 1;
	 end

endmodule //one_sec_counter