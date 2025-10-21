`timescale 1ns/1ps

module game_tb;

  logic clk, reset;
  logic p_stand, p_hit;
  logic [4:0] p_score, d_score;
  logic [5:0] p_hand [0:4], d_hand [0:4];
  logic [1:0] winner;
  logic ready, done;

  // Instantiate the DUT
  game dut (
    .clk(clk),
    .reset(reset),
    .p_stand(p_stand),
    .p_hit(p_hit),
    .p_score(p_score),
    .d_score(d_score),
    .p_hand(p_hand),
    .d_hand(d_hand),
    .winner(winner),
    .ready(ready),
    .done(done)
  );

  // Clock generator
   always #5 clk = ~clk;

  // Test sequence
  initial begin
    clk <= 0;
    reset <= 1;
    p_hit <= 0;
    p_stand <= 0;

    repeat(2) @(posedge clk);
    reset <= 0;
	 
	 repeat(500) @(posedge clk);
	 
    @(posedge clk);
    p_hit <= 1;
    @(posedge clk);
    p_hit <= 0;

    @(posedge clk);
    p_hit <= 1;
    @(posedge clk);
    p_hit <= 0;

    @(posedge clk);
    p_stand <= 1;
    @(posedge clk);
    p_stand <= 0;

    wait (done);
    $stop;
  end

endmodule
