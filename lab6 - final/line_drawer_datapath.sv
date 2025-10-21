module line_drawer_datapath (
    input  logic        clk,
	 output logic 			is_steep, x0_gt_x1, xstart_eq_xend, 
    input logic        	load_points, flip_axes, swap_points, load_regs, update, draw,
	 input  logic [10:0] x0, y0, x1, y1,
	 output logic [10:0] x, y 
);
	logic [10:0] x_start, x_end, y_start, y_end;
	logic [10:0] delta_x, delta_y;
	logic signed [11:0] error;
   logic signed [1:0]  y_step;
	logic [10:0] cur_x, cur_y;


	
	//assign is_steep = ((y1 > y0) ? (y1 - y0) : (y0 - y1)) > ((x1 > x0) ? (x1 - x0) : (x0 - x1));
	assign x0_gt_x1 = (x_start > x_end);
	assign xstart_eq_xend = (cur_x == x_end);
	//assign delta_x = x_end - x_start;
	//assign delta_y =  (y_end > y_start) ? (y_end - y_start) : (y_start - y_end);
	//assign xstart_eq_xend = (x_start == x_end); 

	always_ff @(posedge clk) begin
		if(load_points) begin
			x_start <= x0;
			x_end <= x1;
			y_start <= y0;
			y_end <= y1;
			is_steep <= ((y1 > y0) ? (y1 - y0) : (y0 - y1)) > ((x1 > x0) ? (x1 - x0) : (x0 - x1));
		end
		if(flip_axes) begin
			x_start <= y_start;
			x_end <= y_end;
			y_start <= x_start;
			y_end <= x_end;
		end
		if(swap_points) begin
			x_start <= x_end;
			x_end <= x_start;
			y_start <= y_end;
			y_end <= y_start;
		end
		if(load_regs) begin
			cur_x <= x_start;
			cur_y <= y_start;
			y_step <= (y_start < y_end) ? 1 : -1;
			
			delta_x <= x_end - x_start;
			delta_y <= (y_end > y_start) ? (y_end - y_start) : (y_start - y_end);
			//error <= -$signed((x_end - x_start) >>> 1);
			error <= -((x_end - x_start) >>> 1);
		end
		if(draw) begin
			x <= is_steep ? cur_y : cur_x;
			y <= is_steep ? cur_x : cur_y;
			cur_x <= cur_x + 1;

			if($signed(error + delta_y) >= 0) begin
				//cur_y <= $unsigned(cur_y + y_step);
				cur_y <= (y_step > 0) ? (cur_y + 1) : (cur_y - 1); 
				error <= error + delta_y - delta_x;
			end else begin
				error <= error + delta_y;
			end
		end
	end

endmodule //line_drawer
