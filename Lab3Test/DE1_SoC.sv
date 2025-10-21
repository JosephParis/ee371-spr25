//DE_SoC module that instantiates part1 and part2
module DE1_SoC (CLOCK_50, CLOCK2_50, KEY, FPGA_I2C_SCLK, FPGA_I2C_SDAT, AUD_XCK, 
		        AUD_DACLRCK, AUD_ADCLRCK, AUD_BCLK, AUD_ADCDAT, AUD_DACDAT, SW, LEDR);
	input CLOCK_50, CLOCK2_50;
	input logic [0:0] KEY;
	input logic [9:8] SW;
	output logic [0:0] LEDR;
	// I2C Audio/Video config interface
	output logic FPGA_I2C_SCLK;
	inout FPGA_I2C_SDAT;
	// Audio CODEC
	output logic AUD_XCK;
	input logic AUD_DACLRCK, AUD_ADCLRCK, AUD_BCLK;
	input logic AUD_ADCDAT;
	output logic AUD_DACDAT;
	
	
	logic FPGA_I2C_SCLK1, FPGA_I2C_SCLK2, AUD_XCK1, AUD_XCK2, AUD_DACDAT1, AUD_DACDAT2;
	
	assign FPGA_I2C_SCLK = SW[9] ? FPGA_I2C_SCLK2 : FPGA_I2C_SCLK1;
	assign AUD_XCK = SW[9] ? AUD_XCK2 : AUD_XCK1;
	assign AUD_DACDAT = SW[9] ? AUD_DACDAT2 : AUD_DACDAT1;
	
	assign LEDR[0] = SW[8];
	
				
	part1 p1(.CLOCK_50, .CLOCK2_50, .KEY, .FPGA_I2C_SCLK(FPGA_I2C_SCLK1), .FPGA_I2C_SDAT, .AUD_XCK(AUD_XCK1), 
		        .AUD_DACLRCK, .AUD_ADCLRCK, .AUD_BCLK, .AUD_ADCDAT, .AUD_DACDAT(AUD_DACDAT1), .filtered(SW[8]));	
				  
	part2 p2(.CLOCK_50, .CLOCK2_50, .KEY, .FPGA_I2C_SCLK(FPGA_I2C_SCLK2), .FPGA_I2C_SDAT, .AUD_XCK(AUD_XCK2), 
		        .AUD_DACLRCK, .AUD_ADCLRCK, .AUD_BCLK, .AUD_ADCDAT, .AUD_DACDAT(AUD_DACDAT2), .filtered(SW[8]));	

endmodule //DE1_SoC