`timescale 1 ps / 1 ps
module ram32x8_tb ();

    logic  [4:0] address;
    logic        clock;
    logic  [7:0] data;
    logic        wren;
    logic  [7:0] q;

    ram dut(.address(address), .clock(clock), .data(data), .wren(wren), .q(q));

    // Generate clock: 10ns period
    	
		parameter CLOCK_PERIOD=100; 
		initial begin
			clock <= 0;
			forever #(CLOCK_PERIOD/2) clock <= ~clock; // Forever toggle the clock
		end

    initial begin
        // Initialize signals
        clock <= 0;
        wren <= 0;
        data <= 8'h00;
        address <= 5'b00000;
        

        // Small delay
        #10;

        // Read and display memory contents
        $display("Reading from RAM...");
        for (int i = 0; i < 32; i++) begin
            @(negedge clock);
            address <= i;
            @(posedge clock);
            #10;  // wait for q to settle
            $display("mem[%0d] = %b", i, q);
        end

        $stop;
    end

endmodule
