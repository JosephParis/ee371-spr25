`timescale 1ns / 1ps

module DE1_SoC_tb;

    // Inputs
    logic [3:0] KEY;
    logic [9:0] SW;
    logic CLOCK_50;

    // Outputs
    logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
    logic [9:0] LEDR;
    logic [7:0] VGA_R, VGA_G, VGA_B;
    logic VGA_BLANK_N, VGA_CLK, VGA_HS, VGA_SYNC_N, VGA_VS;

    // Instantiate DUT
    DE1_SoC dut (
        .HEX0(HEX0), .HEX1(HEX1), .HEX2(HEX2), .HEX3(HEX3), .HEX4(HEX4), .HEX5(HEX5),
        .KEY(KEY), .LEDR(LEDR), .SW(SW), .CLOCK_50(CLOCK_50),
        .VGA_R(VGA_R), .VGA_G(VGA_G), .VGA_B(VGA_B),
        .VGA_BLANK_N(VGA_BLANK_N), .VGA_CLK(VGA_CLK),
        .VGA_HS(VGA_HS), .VGA_SYNC_N(VGA_SYNC_N), .VGA_VS(VGA_VS)
    );

    // Clock generation: 50 MHz
    initial CLOCK_50 = 0;
    always #10 CLOCK_50 = ~CLOCK_50;

    // Stimulus
    initial begin
		 // Initial state
		 KEY = 4'b1111;      // All keys unpressed (active-low)
		 SW = 10'b0000000000;

		 // Wait for a few clock cycles before starting
		 repeat (10) @(posedge CLOCK_50);

		 // Apply reset (SW[9] = 1 for one clock cycle)
		 SW[9] = 1'b1;
		 @(posedge CLOCK_50);
		 SW[9] = 1'b0;

		 // Wait for a few clock cycles
		 repeat (50) @(posedge CLOCK_50);

		 // Turn off erase mode (SW[8] = 0)
		 SW[8] = 1'b0;

		 // Press START (KEY[3] = 0 for one cycle)
		 KEY[3] = 1'b0;
		 @(posedge CLOCK_50);
		 KEY[3] = 1'b1;

		 // Wait for a longer time (simulate game processing)
		 repeat (2000) @(posedge CLOCK_50);

		 // Press HIT (KEY[2] = 0 for one cycle)
		 KEY[2] = 1'b0;
		 @(posedge CLOCK_50);
		 KEY[2] = 1'b1;

		 // Wait again
		 repeat (2000) @(posedge CLOCK_50);

		 // Press STAND (KEY[1] = 0 for one cycle)
		 KEY[1] = 1'b0;
		 @(posedge CLOCK_50);
		 KEY[1] = 1'b1;

		 // Let game run and VGA draw
		 repeat (10000) @(posedge CLOCK_50);

		 // Finish simulation
		 @(posedge CLOCK_50);
		 $stop;
	end


endmodule


/*module DE1_SoC_tb;

    // Inputs
    logic [3:0] KEY;
    logic [9:0] SW;
    logic CLOCK_50;

    // Outputs
    logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
    logic [9:0] LEDR;
    logic [7:0] VGA_R, VGA_G, VGA_B;
    logic VGA_BLANK_N, VGA_CLK, VGA_HS, VGA_SYNC_N, VGA_VS;

    // Instantiate the Unit Under Test (UUT)
    DE1_SoC uut (
        .HEX0(HEX0), .HEX1(HEX1), .HEX2(HEX2), .HEX3(HEX3), .HEX4(HEX4), .HEX5(HEX5),
        .KEY(KEY), .LEDR(LEDR), .SW(SW), .CLOCK_50(CLOCK_50),
        .VGA_R(VGA_R), .VGA_G(VGA_G), .VGA_B(VGA_B),
        .VGA_BLANK_N(VGA_BLANK_N), .VGA_CLK(VGA_CLK),
        .VGA_HS(VGA_HS), .VGA_SYNC_N(VGA_SYNC_N), .VGA_VS(VGA_VS)
    );

    // Clock generation
    initial CLOCK_50 <= 0;
    always #10 CLOCK_50 <= ~CLOCK_50; // 50 MHz

    // Test stimulus
    initial begin
        // Reset sequence
        KEY     <= 4'b1111;   SW      <= 10'b0000000000; @(posedge CLOCK_50);
        KEY[3]   <= 1'b0;  repeat (100) @(posedge CLOCK_50);
        KEY[3]   <= 1'b1;     // deassert reset

        // Wait some cycles for game to become ready (depends on design behavior)
        repeat (500) @(posedge CLOCK_50);

        // Simulate player hitting twice
        KEY[2]  <= 1'b0;     // p_hit active (KEY[2] is active low)
        @(posedge CLOCK_50);
        KEY[2]  <= 1'b1;     // release
        repeat (5) @(posedge CLOCK_50);

        KEY[2]  <= 1'b0;
        @(posedge CLOCK_50);
        KEY[2]  <= 1'b1;
        repeat (5) @(posedge CLOCK_50);

        // Simulate player standing
        KEY[1]  <= 1'b0;     // p_stand active
        @(posedge CLOCK_50);
        KEY[1]  <= 1'b1;
        repeat (10) @(posedge CLOCK_50); // wait for game to finish
		  
		  SW[8] <= 1'b1; repeat (500) @(posedge CLOCK_50);
		  SW[8] <= 1'b1; KEY[3]   <= 1'b0;  repeat (100) @(posedge CLOCK_50);
        KEY[3]   <= 1'b1;     // deassert reset

        // Wait some cycles for game to become ready (depends on design behavior)
        repeat (500) @(posedge CLOCK_50);

        // Simulate player hitting twice
        KEY[2]  <= 1'b0;     // p_hit active (KEY[2] is active low)
        @(posedge CLOCK_50);
        KEY[2]  <= 1'b1;     // release
        repeat (5) @(posedge CLOCK_50);

        KEY[2]  <= 1'b0;
        @(posedge CLOCK_50);
        KEY[2]  <= 1'b1;
        repeat (5) @(posedge CLOCK_50);

        // Simulate player standing
        KEY[1]  <= 1'b0;     // p_stand active
        @(posedge CLOCK_50);
        KEY[1]  <= 1'b1;
        repeat (10) @(posedge CLOCK_50); // wait for game to finish

        $stop;
    end

endmodule*/
