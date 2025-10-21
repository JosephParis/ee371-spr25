// FIR filter with clk, reset, data_in, write, read
// Filters input data by subtracting buffered values and accumulates the difference
module FIR #(parameter N = 3)
(
    input  logic        clk,
    input  logic        reset,
    input  logic        write,
    input  logic        read,
    input  logic [23:0] data_in,
    output logic [23:0] data_out
);

    logic [23:0] data_divided, data_buffed;
    logic [23:0] sum1, d, accumulator_q;
    logic empty, full;
    logic cout1, cout2;

    // Sign-extend and shift input
    assign data_divided = {{N{data_in[23]}}, data_in[23:N]};

    // FIFO for buffering past values
    fifo buffer (
        .clk(clk),
        .reset(reset),
        .rd(read & full),
        .wr(write),
        .w_data(data_divided),
        .r_data(data_buffed),
        .empty(empty),
        .full(full)
    );

    // Subtract buffered value from current input
    fullAdder24 adder1 (
        .a(data_divided),
        .b(~data_buffed + 1'b1), // two's complement subtraction
        .cin(1'b0),
        .sum(sum1),
        .cout(cout1)
    );

    // Add accumulator
    fullAdder24 adder2 (
        .a(sum1),
        .b(accumulator_q),
        .cin(cout1),
        .sum(d),
        .cout(cout2)
    );

    // Accumulator register
    always_ff @(posedge clk or posedge reset) begin
        if (reset)
            accumulator_q <= 24'd0;
        else if (read & full)
            accumulator_q <= d;
    end

    // Output
    assign data_out = accumulator_q;

endmodule
