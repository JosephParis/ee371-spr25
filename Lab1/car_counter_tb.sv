//testbench for car_counter
module car_counter_tb ();
  logic clock, reset, incr, decr;
  logic [4:0] count;
  
  
  	car_counter dut(.clock, .reset, .incr, .decr, .count);
		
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
		  
        // count up to 16 and count back down to 0
        incr = 1; decr = 0; repeat(20) @(posedge clock);
		  decr = 1; incr = 0; repeat(20) @(posedge clock);
        $stop;
	end  // initial
  

endmodule  // car_counter_tb