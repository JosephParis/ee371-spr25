// Module that represents a Ram32x3 block using a memory_array
// Has inputs address, clock, data, and wren and one output q.
module task2 (address, clock, data, wren, q);
	input logic clock, wren;
	input logic [4:0] address;
	input logic [2:0] data;
	output logic [2:0] q;
	
	logic [2:0] memory_array [31:0];
	
	always_ff @(posedge clock) begin
		q <= memory_array[address];
		
		if(wren)
			memory_array[address] <= data;
	end

endmodule //task2