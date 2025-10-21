//Takes two inputs representing a outer photosensor and a inner photosensor
//Outputs enter and exit depending on order of outer and inner sensors
module car_detection (clock, reset, outer, inner, enter, exit);
  input logic clock, reset, outer, inner;
  output logic enter, exit;
  
  enum logic [2:0] {both_unblocked, enter1, exit1, enter2, exit2, enter3, exit3} ps, ns;
  
  

  // Output Logic
	assign enter = (ps == enter3) && (~outer && ~inner);
	assign exit = (ps == exit3) && (~outer && ~inner);
  
  // Next State logic
  always_comb begin
	case(ps)
		both_unblocked: 
			if(outer && ~inner)
				ns = enter1;
			else if(inner && ~outer)
				ns = exit1;
			else
				ns = both_unblocked;
		enter1: 
			if(outer && inner)
				ns = enter2;
			else if(outer && ~inner)
				ns = enter1;
			else
				ns = both_unblocked;
		exit1: 
			if(outer && inner)
				ns = exit2;
			else if(inner && ~outer)
				ns = exit1;
			else
				ns = both_unblocked;
		enter2: 
			if(inner && ~outer)
				ns = enter3;
			else if(outer && inner)
				ns = enter2;
			else
				ns = both_unblocked;
		exit2: 
			if(outer && ~inner)
				ns = exit3;
			else if(outer && inner)
				ns = exit2;
			else
				ns = both_unblocked;
		enter3:
			if(inner && ~outer)
				ns = enter3;
			else
				ns = both_unblocked;
		exit3:
			if(outer && ~inner)
				ns = exit3;
			else
				ns = both_unblocked;
		default:
			ns = both_unblocked;
	endcase
  end
  
  always_ff @(posedge clock) begin
	if(reset)
		ps <= both_unblocked;
	else
		ps <= ns;
  end
  
  

endmodule  // car_detection