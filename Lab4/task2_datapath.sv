module task2_datapath(clk, ready, low_greater_high, mid_equals_a, mid_less_a, load_a, load_regs, search_high, search_low, success, SW, set_mid, found, loc);
	input logic clk, ready;
	input logic load_a, load_regs, search_high, search_low, success, set_mid;
	input logic [7:0] SW;
	output logic low_greater_high, mid_equals_a, mid_less_a;
	output logic found;
	output logic [4:0] loc;
	
	logic [7:0] A, q;
	logic [4:0] low, mid, high;
	logic [5:0] sum;
	logic mid_valid;
	
	
	ram mem(.address(mid), .clock(clk), .data(8'b00000000), .wren(1'b0), .q);
	
	assign low_greater_high = low > high;
	assign mid_equals_a = (q == A);
	assign mid_less_a = q < A;
	assign sum = (low + high) >> 1;
	
	/*always_ff @(posedge clk) begin
		if(ready) begin
			found <= 0;
			mid <= 5'b01111;
		end
		if(load_a) A <= SW;
		if(load_regs) begin
			low <= 5'b00000;
			high <= 5'b11111;
		end
		if(search_high) begin
			low <= mid + 1;
		end
		if(search_low) high <= mid - 1;
		if(set_mid) begin
			mid <= sum[4:0];
		end
		if(success) begin
			found <= 1;
			loc <= mid;
		end
	end*/
	
	always_ff @(posedge clk) begin
    if (ready) begin
        found <= 0;
        mid <= 5'b01111;
        mid_valid <= 0;
    end

    if (load_a) A <= SW;

    if (load_regs) begin
        low <= 5'b00000;
        high <= 5'b11111;
    end

    if (set_mid) begin
        mid <= sum[4:0];  // Set the new mid
        mid_valid <= 0;   // Invalidate the output q until next cycle
    end
    else if (!mid_valid) begin
        mid_valid <= 1;   // One cycle later, q has updated
    end

    if (mid_valid) begin
        if (search_high) low <= mid + 1;
        if (search_low) high <= mid - 1;
		  	if (success) begin
				found <= 1;
				loc <= mid;
			end
    end
end

	
	

endmodule //task2_datapath