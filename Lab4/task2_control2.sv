// A module called task2_control2 that creates and outputs different control signals.
module task2_control2(
    input logic clk, reset, s,
    input logic low_greater_high, mid_equals_a, mid_less_a, mid_valid,
    output logic ready, done,
    output logic load_a, load_regs, search_high, search_low, success, set_mid
);
    enum {S_idle, S_mid, S_hold, S_decide, S_done} ps, ns;

	 // Assigning outputs
    assign ready = (ps == S_idle);
    assign done = (ps == S_done);
    assign load_a = (ps == S_idle) & ~s;
    assign load_regs = (ps == S_idle) & s;
    assign search_high = (ps == S_decide) & ~low_greater_high & ~mid_equals_a & mid_less_a;
    assign search_low = (ps == S_decide) & ~low_greater_high & ~mid_equals_a & ~mid_less_a;
    assign success = (ps == S_decide) & mid_equals_a;
    assign set_mid = (ps == S_mid);

    always_ff @(posedge clk) begin
        if (reset) ps <= S_idle;
        else ps <= ns;
    end

	 // States
    always_comb begin
        case (ps)
            S_idle:    ns = s ? S_mid : S_idle;
            S_mid:     ns = S_hold;                     // set mid, then wait
            S_hold:    ns = mid_valid ? S_decide : S_hold;  // wait until q is valid
            S_decide:  ns = (low_greater_high || mid_equals_a) ? S_done : S_mid;
            S_done:    ns = s ? S_done : S_idle;
        endcase
    end

endmodule // task2_control
