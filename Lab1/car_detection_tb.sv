//testbench for car_detection
module car_detection_tb ();
	logic clock, reset, outer, inner;
	logic enter, exit;
  
  car_detection dut(.clock, .reset, .outer, .inner, .enter, .exit);
		
	parameter CLOCK_PERIOD=100; 
	initial begin
		clock <= 0;
		forever #(CLOCK_PERIOD/2) clock <= ~clock; // Forever toggle the clock
	end

	initial begin
	
	// Initial reset
        reset = 1;

        // Hold reset for one clock cycle
        #(CLOCK_PERIOD);
        reset = 0;
		  
		  outer = 0; inner = 0; @(posedge clock);
		  outer = 1; inner = 0; @(posedge clock);
		  outer = 1; inner = 1; @(posedge clock);
		  outer = 0; inner = 1; @(posedge clock);
		  outer = 0; inner = 0; @(posedge clock); //enter should be 1
		  
		  outer = 0; inner = 0; @(posedge clock);
		  outer = 0; inner = 1; @(posedge clock);
		  outer = 1; inner = 1; @(posedge clock);
		  outer = 1; inner = 0; @(posedge clock);
		  outer = 0; inner = 0; @(posedge clock); //exit should be 1
		  
		  outer = 0; inner = 0; @(posedge clock);
		  outer = 1; inner = 0; @(posedge clock);
		  outer = 1; inner = 1; @(posedge clock);
		  outer = 1; inner = 0; @(posedge clock);
		  outer = 0; inner = 0; @(posedge clock); //no change to outputs
		  
		  outer = 0; inner = 0; @(posedge clock);
		  outer = 0; inner = 1; @(posedge clock);
		  outer = 1; inner = 1; @(posedge clock);
		  outer = 0; inner = 1; @(posedge clock);
		  outer = 0; inner = 0; @(posedge clock); //no change to outputs
		  
		  outer = 0; inner = 0; @(posedge clock);
		  outer = 0; inner = 1; @(posedge clock);
		  outer = 0; inner = 0; @(posedge clock);
		  outer = 1; inner = 0; @(posedge clock);
		  outer = 0; inner = 0; @(posedge clock); //no change to outputs
        $stop;
	end  // initial
  


endmodule  // car_detection_tb