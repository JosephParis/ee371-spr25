`timescale 1ns / 1ps

module line_drawer_tb();

    logic clk;
    logic reset;
    logic [10:0] x0, y0, x1, y1;
    logic [10:0] x, y;
    logic done;

    int test_num = 0;

    line_drawer_save dut (
        .clk(clk), .reset(reset),
        .x0(x0), .y0(y0), .x1(x1), .y1(y1),
        .x(x), .y(y), .done(done)
    );

    initial clk = 0;
    always #10 clk = ~clk;

    initial begin
        reset = 1;
        x0 = 0; y0 = 0; x1 = 0; y1 = 0;
        #100;

        // Test 1: Gradual Right-Up
        test_num = 1;
        x0 = 20; y0 = 40; x1 = 80; y1 = 30;
        reset = 1; @(posedge clk); reset = 0;
        while (!done) @(posedge clk);

        // Test 2: Gradual Left-Down
        test_num = 2;
        x0 = 80; y0 = 30; x1 = 20; y1 = 40;
        reset = 1; @(posedge clk); reset = 0;
        while (!done) @(posedge clk);

        // Test 3: Gradual Left-Up
        test_num = 3;
        x0 = 80; y0 = 40; x1 = 20; y1 = 30;
        reset = 1; @(posedge clk); reset = 0;
        while (!done) @(posedge clk);

        // Test 4: Gradual Right-Down
        test_num = 4;
        x0 = 20; y0 = 30; x1 = 80; y1 = 40;
        reset = 1; @(posedge clk); reset = 0;
        while (!done) @(posedge clk);

        // Test 5: Steep Right-Up
        test_num = 5;
        x0 = 40; y0 = 80; x1 = 50; y1 = 20;
        reset = 1; @(posedge clk); reset = 0;
        while (!done) @(posedge clk);

        // Test 6: Steep Left-Down
        test_num = 6;
        x0 = 50; y0 = 20; x1 = 40; y1 = 80;
        reset = 1; @(posedge clk); reset = 0;
        while (!done) @(posedge clk);

        // Test 7: Steep Left-Up
        test_num = 7;
        x0 = 50; y0 = 80; x1 = 40; y1 = 20;
        reset = 1; @(posedge clk); reset = 0;
        while (!done) @(posedge clk);

        // Test 8: Steep Right-Down
        test_num = 8;
        x0 = 40; y0 = 20; x1 = 50; y1 = 80;
        reset = 1; @(posedge clk); reset = 0;
        while (!done) @(posedge clk);

        test_num = 9; // Done
        $stop;
    end

endmodule
