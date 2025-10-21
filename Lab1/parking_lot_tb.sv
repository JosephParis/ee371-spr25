//testbench for parking_lot
module parking_lot_tb ();

	logic clock, reset;
	logic [1:0] switches;
	logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
	logic [1:0] LEDS;


  parking_lot dut(.clock, .reset, .switches, .HEX0, .HEX1, .HEX2, .HEX3, .HEX4, .HEX5, .LEDS);
		
	parameter CLOCK_PERIOD=100; 
	initial begin
		clock <= 0;
		forever #(CLOCK_PERIOD/2) clock <= ~clock; // Forever toggle the clock
	end

	int i;
	initial begin
		
		// Initial reset
		  reset = 1;

		  // Hold reset for one clock cycle
		  #(CLOCK_PERIOD);
		  reset = 0;
		  for (i=0; i < 18; i+=1) begin
			  switches[1] = 0; switches[0] = 0; @(posedge clock);
			  switches[1] = 1; switches[0] = 0; @(posedge clock);
			  switches[1] = 1; switches[0] = 1; @(posedge clock);
			  switches[1] = 0; switches[0] = 1; @(posedge clock);
			  switches[1] = 0; switches[0] = 0; @(posedge clock); //enter should be 1
		  end
		  
		  for (i=0; i < 18; i+=1) begin
			  switches[1] = 0; switches[0] = 0; @(posedge clock);
			  switches[1] = 0; switches[0] = 1; @(posedge clock);
			  switches[1] = 1; switches[0] = 1; @(posedge clock);
			  switches[1] = 1; switches[0] = 0; @(posedge clock);
			  switches[1] = 0; switches[0] = 0; @(posedge clock); //exit should be 1
		  end
		  
		  $stop;
		end  // initial

endmodule  // parking_lot_tb