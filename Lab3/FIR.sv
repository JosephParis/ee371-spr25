// FIR filter with three inputs clk, reset, and data_in
// One output data_out. Filters out the noise from data_in and outputs the noiseless data
module FIR  #(parameter N=5)
(clk, reset, data_in, data_out);
	input logic clk, reset;
	input logic [23:0] data_in;
	output logic [23:0] data_out;
	
	logic [23:0] data_divided, data_buffed, data_buffed2, sum1, d, q;

	logic empty, full;
	//, cout1, cout2;
	

	fifo buffer(.clk, .reset, .rd(full), .wr(1'b1), .empty, .full, .w_data(data_divided), .r_data(data_buffed));
	
	assign data_divided = {{N{data_in[23]}}, data_in[23:N]};
	
	assign data_out = full ? d : 24'b0;
	assign data_buffed2 = full ? data_buffed : 24'b0;
	
	fullAdder24 adder1(.a(data_divided), .b(-data_buffed2), .cin(1'b0), .sum(sum1), .cout(cout1));
	fullAdder24 adder2(.a(sum1), .b(q), .cin(cout1), .sum(d), .cout(cout2));
	
	// Accumulator - just a dff
	always_ff @(posedge clk) begin
		if(reset) begin
			q <= 0;
		end
		else if (full) begin
			q <= d;
		end
	end

endmodule //FIR