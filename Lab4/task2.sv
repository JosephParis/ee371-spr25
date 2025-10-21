module task2(CLOCK_50, SW, KEY, HEX0, HEX1, LEDR);
	input logic CLOCK_50;
	input logic [7:0] SW;
	input logic [3:0] KEY;
	output logic [6:0] HEX0, HEX1;
	output logic [9:0] LEDR;
	
	logic	low_greater_high, mid_equals_a, mid_less_a, ready;
	logic load_a, load_regs, search_high, search_low, success, set_mid, mid_valid;
	logic [4:0] loc;
	logic [3:0] ten, one;
	
	task2_control2 control(.clk(CLOCK_50), .reset(~KEY[0]), .s(~KEY[3]), .mid_valid, .ready, .done(LEDR[9]), .low_greater_high, 
	.mid_equals_a, .mid_less_a, .load_a, .load_regs, .search_high, .search_low, .success, .set_mid);
	task2_datapath2 datapath(.clk(CLOCK_50), .ready, .low_greater_high, .mid_equals_a, .mid_less_a, 
	.load_a, .load_regs, .search_high, .search_low, .success, .SW, .set_mid, .found(LEDR[0]), .mid_valid, .loc);

	assign ten = ~KEY[0] ? 7'b1111111 : loc/10;
	assign one = ~KEY[0] ? 7'b1111111 : loc%10;
	
	seg7 tens(.hex(ten), .leds(HEX1));
	seg7 ones(.hex(one), .leds(HEX0));



endmodule //task2