// task3 a Ram32x3 implementation with a seperate read and write address
// Has inputs wraddress, rdaddress, clock, data, and wren and one output q.
module task3 (clock, data, rdaddress, wraddress, wren, q);
	input logic clock, wren;
	input logic [4:0] rdaddress, wraddress;
	input logic [2:0] data;
	output logic [2:0] q;
	
	ram32x3port2 memory (.clock, .data, .rdaddress, .wraddress, .wren, .q);

endmodule //task3