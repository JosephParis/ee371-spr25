module counter (
    input clk,
    input reset,
	 input inc,
    output logic [12:0] count // 16 bits needed for values up to 479999
);

    always @(posedge clk) begin
        if (reset) begin
            count <= 0;
        end else if (count == 13'd4799 & inc) begin
            count <= 0;
        end else if (inc) begin
            count <= count + 13'd1;
        end
		  else begin
				count <= count;
		  end
    end

endmodule
