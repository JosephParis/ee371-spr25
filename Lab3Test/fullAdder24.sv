module fullAdder24 (
    input  logic [23:0] a,
    input  logic [23:0] b,
    input  logic        cin,
    output logic [23:0] sum,
    output logic        cout
);
    // Use 25-bit intermediate to capture carry-out
    logic [24:0] temp_sum;

    always_comb begin
        temp_sum = {1'b0, a} + {1'b0, b} + cin;
        sum  = temp_sum[23:0];
        cout = temp_sum[24];
    end

endmodule
