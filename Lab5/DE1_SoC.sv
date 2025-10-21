/* Top level module of the FPGA that takes the onboard resources 
 * as input and outputs the lines drawn from the VGA port.
 *
 * Inputs:
 *   KEY 			- On board keys of the FPGA
 *   SW 			- On board switches of the FPGA
 *   CLOCK_50 		- On board 50 MHz clock of the FPGA
 *
 * Outputs:
 *   HEX 			- On board 7 segment displays of the FPGA
 *   LEDR 			- On board LEDs of the FPGA
 *   VGA_R 			- Red data of the VGA connection
 *   VGA_G 			- Green data of the VGA connection
 *   VGA_B 			- Blue data of the VGA connection
 *   VGA_BLANK_N 	- Blanking interval of the VGA connection
 *   VGA_CLK 		- VGA's clock signal
 *   VGA_HS 		- Horizontal Sync of the VGA connection
 *   VGA_SYNC_N 	- Enable signal for the sync of the VGA connection
 *   VGA_VS 		- Vertical Sync of the VGA connection
 */
module DE1_SoC (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, LEDR, SW, CLOCK_50, 
	VGA_R, VGA_G, VGA_B, VGA_BLANK_N, VGA_CLK, VGA_HS, VGA_SYNC_N, VGA_VS);
	
	output logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
	output logic [9:0] LEDR;
	input logic [3:0] KEY;
	input logic [9:0] SW;
	input CLOCK_50;
	output [7:0] VGA_R;
	output [7:0] VGA_G;
	output [7:0] VGA_B;
	output VGA_BLANK_N;
	output VGA_CLK;
	output VGA_HS;
	output VGA_SYNC_N;
	output VGA_VS;
	
	assign HEX0 = '1;
	assign HEX1 = '1;
	assign HEX2 = '1;
	assign HEX3 = '1;
	assign HEX4 = '1;
	assign HEX5 = '1;
	assign LEDR[8:0] = SW[8:0];
	
	logic [10:0] x0, y0, x1, y1, x, y;
	logic color;
	
	VGA_framebuffer fb (
		.clk50			(CLOCK_50), 
		.reset			(1'b0), 
		.x, 
		.y,
		.pixel_color	(color), 
		.pixel_write	(1'b1),
		.VGA_R, 
		.VGA_G, 
		.VGA_B, 
		.VGA_CLK, 
		.VGA_HS, 
		.VGA_VS,
		.VGA_BLANK_n	(VGA_BLANK_N), 
		.VGA_SYNC_n		(VGA_SYNC_N));
				
	logic done;

	line_drawer_save lines (.clk(CLOCK_50), .reset(1'b0), .x0, .y0, .x1, .y1, .x, .y, .done);
	
	assign LEDR[9] = done;
	parameter CENTER_X = 160;
	parameter CENTER_Y = 120;
	parameter RADIUS   = 50;

	logic [3:0] index;
	logic [31:0] divided_clocks;
	logic clk;

	assign clk = divided_clocks[24]; // ~1Hz

	clock_divider div(.clock(CLOCK_50), .divided_clocks(divided_clocks));

	always_ff @(posedge clk) begin
		if(~KEY[0]) begin
			index <= 0;
		end
		if (SW[9]) begin
			color <= 0;
		end else begin
			color <= 1;
		end
		if(index == 15) begin
			index <= 0;
		end else begin
			index <= index + 1;
		end
	end
	
	/*assign x0 = 20;
	assign y0 = 30;
	assign x1 = 100;
	assign y1 = 30;*/
	
	always_comb begin
		x0 = CENTER_X;
		y0 = CENTER_Y;
		case (index)
			4'd0:  begin x1 = CENTER_X + 50;  y1 = CENTER_Y;      end  // 0°
			4'd1:  begin x1 = CENTER_X + 47;  y1 = CENTER_Y - 19; end  // ~22.5°
			4'd2:  begin x1 = CENTER_X + 35;  y1 = CENTER_Y - 35; end  // ~45°
			4'd3:  begin x1 = CENTER_X + 19;  y1 = CENTER_Y - 47; end  // ~67.5°
			4'd4:  begin x1 = CENTER_X;       y1 = CENTER_Y - 50; end  // 90°
			4'd5:  begin x1 = CENTER_X - 19;  y1 = CENTER_Y - 47; end  // ~112.5°
			4'd6:  begin x1 = CENTER_X - 35;  y1 = CENTER_Y - 35; end  // ~135°
			4'd7:  begin x1 = CENTER_X - 47;  y1 = CENTER_Y - 19; end  // ~157.5°
			4'd8:  begin x1 = CENTER_X - 50;  y1 = CENTER_Y;      end  // 180°
			4'd9:  begin x1 = CENTER_X - 47;  y1 = CENTER_Y + 19; end  // ~202.5°
			4'd10: begin x1 = CENTER_X - 35;  y1 = CENTER_Y + 35; end  // ~225°
			4'd11: begin x1 = CENTER_X - 19;  y1 = CENTER_Y + 47; end  // ~247.5°
			4'd12: begin x1 = CENTER_X;       y1 = CENTER_Y + 50; end  // 270°
			4'd13: begin x1 = CENTER_X + 19;  y1 = CENTER_Y + 47; end  // ~292.5°
			4'd14: begin x1 = CENTER_X + 35;  y1 = CENTER_Y + 35; end  // ~315°
			4'd15: begin x1 = CENTER_X + 47;  y1 = CENTER_Y + 19; end  // ~337.5°
			default: begin x1 = CENTER_X; y1 = CENTER_Y; end
		endcase
	end
	
endmodule  // DE1_SoC



  

  
