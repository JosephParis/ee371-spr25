// fullAdder24 module with three inputs a, b, and cin 
// And 2 outputs sum, and cout
module fullAdder24 (
    input  logic signed [23:0] a,
    input  logic signed [23:0] b,
    input  logic        cin,
    output logic signed [23:0] sum,
    output logic        cout
);
	 assign {cout, sum} = a + b + cin;

endmodule //fullAdder24
