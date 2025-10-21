// Module called line_drawer_control that outputs some control signals
// in order to draw a straight line between two points.
module line_drawer_control (
    input  logic        clk, reset, start, is_steep, x0_gt_x1, xstart_eq_xend, 
    output logic        ready, done, load_points, flip_axes, swap_points, load_regs, update, draw
);

	enum {s_idle, s_flip, s_swap, s_load, s_draw, s_done} ps, ns;

   assign ready = (ps == s_idle);
	assign done = (ps == s_done);
	assign load_points = (ps == s_idle) & start;
	assign flip_axes = (ps == s_flip) & is_steep;
	assign swap_points = (ps == s_swap) & x0_gt_x1;
	assign load_regs = (ps == s_load);
	assign update = (ps == s_draw) & ~xstart_eq_xend;
	assign draw = (ps == s_draw);
	
	
	
	always_ff @(posedge clk) begin
		if(reset) begin
			ps <= s_idle;
		end else begin
			ps <= ns;
		end
	end
	
	always_comb begin
		case(ps)
			s_idle: ns = start ? s_flip : s_idle;
			s_flip: ns = s_swap;
			s_swap: ns = s_load;
			s_load: ns = s_draw;
			s_draw: ns = xstart_eq_xend ? s_done : s_draw;
			s_done: ns = start ? s_done : s_idle;
		endcase
	end

endmodule //line_drawer
