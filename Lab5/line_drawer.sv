/* Given two points on the screen this module draws a line between
 * those two points by coloring necessary pixels
 *
 * Inputs:
 *   clk    - should be connected to a 50 MHz clock
 *   reset  - resets the module and starts over the drawing process
 *	 x0 	- x coordinate of the first end point
 *   y0 	- y coordinate of the first end point
 *   x1 	- x coordinate of the second end point
 *   y1 	- y coordinate of the second end point
 *
 * Outputs:
 *   x 		- x coordinate of the pixel to color
 *   y 		- y coordinate of the pixel to color
 *   done	- flag that line has finished drawing
 *
 */
module line_drawer (
    input  logic        clk, reset,
    input  logic [10:0] x0, y0, x1, y1,
    output logic [10:0] x, y,
    output logic        done
);

    // Internal control registers
    logic        active;
    logic [10:0] x_start, x_end, y_start, y_end;
    logic [10:0] cur_x, cur_y;
    logic [10:0] deltax, deltay;
    logic signed [11:0] error;
    logic signed [1:0]  y_step;
    logic               is_steep;

    always_ff @(posedge clk) begin
        if (reset) begin
            // Initialization on reset
            x       <= 11'd0;
            y       <= 11'd0;
            done    <= 1'b0;
            active  <= 1'b0;
            cur_x   <= 11'd0;
            cur_y   <= 11'd0;
            x_start <= 11'd0;
            x_end   <= 11'd0;
            y_start <= 11'd0;
            y_end   <= 11'd0;
            error   <= 12'sd0;
        end else begin
			if (!active) begin
				 // Determine if line is steep
				 is_steep = (y1 > y0 ? y1 - y0 : y0 - y1) > (x1 > x0 ? x1 - x0 : x0 - x1);

				 // Swap coordinates if steep
				 if (is_steep) begin
					  x_start = y0;
					  y_start = x0;
					  x_end   = y1;
					  y_end   = x1;
				 end else begin
					  x_start = x0;
					  y_start = y0;
					  x_end   = x1;
					  y_end   = y1;
				 end

				 // Always draw from left to right
					 if (x_start > x_end) begin
						  logic [10:0] temp;
						  temp = x_start; x_start = x_end; x_end = temp;
						  temp = y_start; y_start = y_end; y_end = temp;
					 end

					 // Calculate deltas and step
					 deltax = x_end - x_start;
					 deltay = (y_end > y_start) ? (y_end - y_start) : (y_start - y_end);
					 y_step = (y_end > y_start) ? 1 : -1;

					 // Initialize state
					 cur_x  <= x_start;
					 cur_y  <= y_start;
					 error  <= -$signed(deltax) >>> 1;
					 active <= 1'b1;
					 done   <= 1'b0;

				end else begin
					 // Output pixel coordinates (un-swap if steep)
					 if (is_steep) begin
						  x <= cur_y;
						  y <= cur_x;
					 end else begin
						  x <= cur_x;
						  y <= cur_y;
					 end

					 // Check for end of line
					 if (cur_x == x_end) begin
						  done   <= 1'b1;
						  active <= 1'b0;
					 end else begin
						  // Advance along major axis (x)
						  cur_x <= cur_x + 1;
						  error <= error + deltay;

						  // Conditionally move minor axis (y)
						  if (error >= 0) begin
								cur_y <= $signed(cur_y) + y_step;
								error <= error - deltax;
						  end
					 end
				end

            /*if (!active) begin
                // Determine if line is steep
                is_steep = (y1 > y0 ? y1 - y0 : y0 - y1) > (x1 > x0 ? x1 - x0 : x0 - x1);

                // Swap coordinates if steep
                if (is_steep) begin
                    x_start = y0;
                    y_start = x0;
                    x_end   = y1;
                    y_end   = x1;
                end else begin
                    x_start = x0;
                    y_start = y0;
                    x_end   = x1;
                    y_end   = y1;
                end

                // Always draw left to right
                if (x_start > x_end) begin
                    logic [10:0] temp;
                    temp = x_start; x_start = x_end; x_end = temp;
                    temp = y_start; y_start = y_end; y_end = temp;
                end

                // Deltas and y_step
                deltax = x_end - x_start;
                deltay = (y_end > y_start) ? (y_end - y_start) : (y_start - y_end);
                y_step = (y_start < y_end) ? 1 : -1;

                // Initialize
                cur_x  <= x_start;
                cur_y  <= y_start;
                error  <= -$signed(deltax) >>> 1; // -deltax/2
                active <= 1'b1;
                done   <= 1'b0;
            end else begin
                // Output pixel coordinates
                if (is_steep) begin
                    x <= cur_y;
                    y <= cur_x;
                end else begin
                    x <= cur_x;
                    y <= cur_y;
                end

                // Check if we're done
                if (cur_x == x_end) begin
                    done   <= 1'b1;
                    active <= 1'b0;
                end else begin
                    cur_x <= cur_x + 1;
                    error <= error + deltay;

                    if (error >= 0) begin
                        cur_y <= $unsigned($signed(cur_y) + y_step);
                        error <= error - deltax;
                    end
                end
            end*/
        end
    end

endmodule //line_drawer
