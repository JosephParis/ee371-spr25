// A module that instantiates a ram32x3 block
// Has inputs address, clock, data, and wren and one output q.
module task1 (address, clock, data, wren, q);
	input logic clock, wren;
	input logic [4:0] address;
	input logic [2:0] data;
	output logic [2:0] q;
	
	ram32x3 memory (.address, .clock, .data, .wren, .q);

endmodule //task1