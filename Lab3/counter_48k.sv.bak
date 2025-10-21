module counter_48k (
    input clk,
    input reset,
	 input inc,
    output logic [15:0] count // 19 bits needed for values up to 479999
);

    always @(posedge clk) begin
        if (reset) begin
            count <= 0;
        end else if (count == 19'd47999 & inc) begin
            count <= 0;
        end else if (inc) begin
            count <= count + 1;
        end
		  else begin
				count <= count;
		  end
    end

endmodule
