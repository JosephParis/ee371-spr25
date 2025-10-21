// A Counter that takes two inputs incr and decr
// Count increases by 1 if incr is true and decr by 1 if decr is true. 
// Max count of 16 and min count of 0
module car_counter (clock, reset, incr, decr, count);
  input  logic clock, reset, incr, decr;
  output logic [4:0] count;
  
  always_ff @(posedge clock) begin
	if(reset)
		count <= 5'b00000;
	else if(incr && count < 5'b10000)
		count <= count + 1;
	else if(decr && count > 5'b00000)
		count <= count - 1;
	else
		count <= count;
  end

endmodule  // car_counter