// Module for the De1_Soc, instantiates one_sec_counter, task2, 6 seg7s and task3
// top level so manages all the inputs and outputs for the system
module DE1_SoC (CLOCK_50, HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, SW, KEY);

	input  logic		 CLOCK_50;	// 50MHz clock
	output logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;	// active low
	input logic [9:0] SW;
	input logic [3:0] KEY; //active low
	logic [3:0] tens2, ones2, tens3, ones3;       // Decimal digits (0–3 and 0–9)
	logic [2:0] out2, out3, segout;
	logic wren2, wren3, reset;
	logic [4:0] read_address3, write_address;
	
	// reset and enable logic
	assign reset = ~KEY[3];
	assign wren2 = ~SW[9] & (SW[0] | reset);
	assign wren3 = SW[9] & (SW[0] | reset);
	
	assign write_address = reset ? '0 : SW[8:4];
	
	one_sec_counter counter(.clk(CLOCK_50), .reset, .count(read_address3));
		
	task2 memory_module2(.address(write_address), .clock(CLOCK_50), .data(SW[3:1]), 
	.wren(wren2), .q(out2));
	task3 memory_module3(.clock(CLOCK_50), .data(SW[3:1]), .rdaddress(read_address3), 
	.wraddress(write_address), .wren(wren3), .q(out3));
	
	//Hex display logic
	always_comb begin
		 tens2 = SW[8:4] / 10;
		 ones2 = SW[8:4] % 10;
		 tens3 = read_address3 / 10;
		 ones3 = read_address3 % 10;
	end
	
	assign segout = SW[9] ? out3 : out2;
	
	seg7 display5(.hex(tens2), .leds(HEX5));
	seg7 display4(.hex(ones2), .leds(HEX4));
	seg7 display3(.hex(tens3), .leds(HEX3));
	seg7 display2(.hex(ones3), .leds(HEX2));
	seg7 display1(.hex(SW[3:1]), .leds(HEX1));
	seg7 display0(.hex({1'b0, segout}), .leds(HEX0));


endmodule  // DE1_SoC