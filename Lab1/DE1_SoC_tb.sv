/* testbench for the DE1_SoC */
module DE1_SoC_tb();

	// define signals
	logic	CLOCK_50;
	logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
	logic [9:0] LEDR;
	logic [35:0] V_GPIO;

  DE1_SoC dut(.CLOCK_50, .HEX0, .HEX1, .HEX2, .HEX3, .HEX4, .HEX5, .LEDR, .V_GPIO);
		
	parameter CLOCK_PERIOD=100; 
	initial begin
		CLOCK_50 <= 0;
		forever #(CLOCK_PERIOD/2) CLOCK_50 <= ~CLOCK_50; // Forever toggle the clock
	end

	int i;
	initial begin
		
		// Initial reset
		  V_GPIO[24] = 1;

		  // Hold reset for one clock cycle
		  #(CLOCK_PERIOD);
		  V_GPIO[24] = 0;
		  for (i=0; i < 18; i+=1) begin
			  V_GPIO[29] = 0; V_GPIO[28] = 0; @(posedge CLOCK_50);
			  V_GPIO[29] = 1; V_GPIO[28] = 0; @(posedge CLOCK_50);
			  V_GPIO[29] = 1; V_GPIO[28] = 1; @(posedge CLOCK_50);
			  V_GPIO[29] = 0; V_GPIO[28] = 1; @(posedge CLOCK_50);
			  V_GPIO[29] = 0; V_GPIO[28] = 0; @(posedge CLOCK_50); //enter should be 1
		  end
		  
		  for (i=0; i < 18; i+=1) begin
			  V_GPIO[29] = 0;	V_GPIO[28] = 0; @(posedge CLOCK_50);
			  V_GPIO[29] = 0; V_GPIO[28] = 1; @(posedge CLOCK_50);
			  V_GPIO[29] = 1; V_GPIO[28] = 1; @(posedge CLOCK_50);
			  V_GPIO[29] = 1; V_GPIO[28] = 0; @(posedge CLOCK_50);
			  V_GPIO[29] = 0; V_GPIO[28] = 0; @(posedge CLOCK_50); //exit should be 1
		  end
		  
		  $stop;
		end  // initial
endmodule  // DE1_SoC_tb
