// Module called line_drawer_save that instantiates line_drawer_datapath and line_drawer_control
// in order to draw a straight line between two points.
module line_drawer_save (
    input  logic        clk, reset,
    input  logic [10:0] x0, y0, x1, y1,
    output logic [10:0] x, y,
    output logic        done
);

	logic ready, start;
	logic is_steep, x0_gt_x1, xstart_eq_xend, load_points;
	logic flip_axes, swap_points, load_regs, update, draw;
	
	assign start = ~done;

	line_drawer_datapath datapath(.clk, .is_steep, .x0_gt_x1, 
		.xstart_eq_xend, .load_points, .flip_axes, 
		.swap_points, .load_regs, .update, .draw, .x0, .y0, .x1, .y1, .x, .y);
	
	line_drawer_control control(.clk, .reset, .start, .is_steep, 
		.x0_gt_x1, .xstart_eq_xend, .ready, .done, 
		.load_points, .flip_axes, .swap_points, .load_regs, .update, .draw);

endmodule //line_drawer_save
