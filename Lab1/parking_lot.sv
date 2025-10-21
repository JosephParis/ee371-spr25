// Takes switches as an input, and has HEXes and LEDS as outputs
// Instantiates a car_detection and car_counter module
// Whenever a car is detected entering the counter increases by 1, whenever a car is detected leaving
// the counter decreases by 1. Changes are displayed on the HEXes, LEDS represent values of sensors controlled
// by the switches.
module parking_lot (clock, reset, switches, HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, LEDS);

input logic clock, reset;
input logic [1:0] switches;
output logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
output logic [1:0] LEDS;
logic enter, exit;
logic [4:0] count;


assign LEDS[1] = switches[1];
assign LEDS[0] = switches[0];

car_detection detector(.clock, .reset, .outer(switches[1]), 
.inner(switches[0]), .enter, .exit);

car_counter counter(.clock, .reset, .incr(enter), .decr(exit), .count);
	
	
always_comb begin
    case (count)
        5'b00000: begin
            HEX5 = 7'b1000110;
            HEX4 = 7'b1000111;
            HEX3 = 7'b0000110;
            HEX2 = 7'b0001000;
            HEX1 = 7'b1001110;
            HEX0 = 7'b1000000;
        end
        5'b00001: begin
            HEX5 = 7'b1111111;
            HEX4 = 7'b1111111;
            HEX3 = 7'b1111111;
            HEX2 = 7'b1111111;
            HEX1 = 7'b1000000;
            HEX0 = 7'b1111001; // 1
        end
        5'b00010: begin
            HEX5 = 7'b1111111;
            HEX4 = 7'b1111111;
            HEX3 = 7'b1111111;
            HEX2 = 7'b1111111;
            HEX1 = 7'b1000000;
            HEX0 = 7'b0100100; // 2
        end
        5'b00011: begin
            HEX5 = 7'b1111111;
            HEX4 = 7'b1111111;
            HEX3 = 7'b1111111;
            HEX2 = 7'b1111111;
            HEX1 = 7'b1000000;
            HEX0 = 7'b0110000; // 3
        end
        5'b00100: begin
            HEX5 = 7'b1111111;
            HEX4 = 7'b1111111;
            HEX3 = 7'b1111111;
            HEX2 = 7'b1111111;
            HEX1 = 7'b1000000;
            HEX0 = 7'b0011001; // 4
        end
        5'b00101: begin
            HEX5 = 7'b1111111;
            HEX4 = 7'b1111111;
            HEX3 = 7'b1111111;
            HEX2 = 7'b1111111;
            HEX1 = 7'b1000000;
            HEX0 = 7'b0010010; // 5
        end
        5'b00110: begin
            HEX5 = 7'b1111111;
            HEX4 = 7'b1111111;
            HEX3 = 7'b1111111;
            HEX2 = 7'b1111111;
            HEX1 = 7'b1000000;
            HEX0 = 7'b0000010; // 6
        end
        5'b00111: begin
            HEX5 = 7'b1111111;
            HEX4 = 7'b1111111;
            HEX3 = 7'b1111111;
            HEX2 = 7'b1111111;
            HEX1 = 7'b1000000;
            HEX0 = 7'b1111000; // 7
        end
        5'b01000: begin
            HEX5 = 7'b1111111;
            HEX4 = 7'b1111111;
            HEX3 = 7'b1111111;
            HEX2 = 7'b1111111;
            HEX1 = 7'b1000000;
            HEX0 = 7'b0000000; // 8
        end
        5'b01001: begin
            HEX5 = 7'b1111111;
            HEX4 = 7'b1111111;
            HEX3 = 7'b1111111;
            HEX2 = 7'b1111111;
            HEX1 = 7'b1000000;
            HEX0 = 7'b0010000; // 9
        end
        5'b01010: begin
            HEX5 = 7'b1111111;
            HEX4 = 7'b1111111;
            HEX3 = 7'b1111111;
            HEX2 = 7'b1111111;
            HEX1 = 7'b1111001;
            HEX0 = 7'b1000000; // 10
        end
        5'b01011: begin
            HEX5 = 7'b1111111;
            HEX4 = 7'b1111111;
            HEX3 = 7'b1111111;
            HEX2 = 7'b1111111;
            HEX1 = 7'b1111001;
            HEX0 = 7'b1111001; // 11
        end
        5'b01100: begin
            HEX5 = 7'b1111111;
            HEX4 = 7'b1111111;
            HEX3 = 7'b1111111;
            HEX2 = 7'b1111111;
            HEX1 = 7'b1111001;
            HEX0 = 7'b0100100; // 12
        end
        5'b01101: begin
            HEX5 = 7'b1111111;
            HEX4 = 7'b1111111;
            HEX3 = 7'b1111111;
            HEX2 = 7'b1111111;
            HEX1 = 7'b1111001;
            HEX0 = 7'b0110000; // 13
        end
        5'b01110: begin
            HEX5 = 7'b1111111;
            HEX4 = 7'b1111111;
            HEX3 = 7'b1111111;
            HEX2 = 7'b1111111;
            HEX1 = 7'b1111001;
            HEX0 = 7'b0011001; // 14
        end
        5'b01111: begin
            HEX5 = 7'b1111111;
            HEX4 = 7'b1111111;
            HEX3 = 7'b1111111;
            HEX2 = 7'b1111111;
            HEX1 = 7'b1111001;
            HEX0 = 7'b0010010; // 15
        end
        5'b10000: begin
            HEX5 = 7'b0001110;
            HEX4 = 7'b1000001;
            HEX3 = 7'b1000111;
            HEX2 = 7'b1000111;
            HEX1 = 7'b1111001;
            HEX0 = 7'b0000010; // FULL (16)
        end
        default: begin
            HEX5 = 7'b1111111;
            HEX4 = 7'b1111111;
            HEX3 = 7'b1111111;
            HEX2 = 7'b1111111;
            HEX1 = 7'b1111111;
            HEX0 = 7'b1111111; // default
        end
    endcase
end


endmodule  // parking_lot