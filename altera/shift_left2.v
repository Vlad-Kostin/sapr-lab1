// Variant 9: 9-bit one-hot circular shift register, left by 2 positions.
// D is the current one-hot state; Q is the next state.
module shift_left2
(
    C, R, D, Q
);

input C;
input R;
input [8:0] D;
output [8:0] Q;
reg [8:0] Q;

// Combinational next-state description, following the methodical example.
always @(D)
begin
    case (D)
        9'b000000001 : Q = 9'b000000100; // Q0 -> Q2
        9'b000000010 : Q = 9'b000001000; // Q1 -> Q3
        9'b000000100 : Q = 9'b000010000; // Q2 -> Q4
        9'b000001000 : Q = 9'b000100000; // Q3 -> Q5
        9'b000010000 : Q = 9'b001000000; // Q4 -> Q6
        9'b000100000 : Q = 9'b010000000; // Q5 -> Q7
        9'b001000000 : Q = 9'b100000000; // Q6 -> Q8
        9'b010000000 : Q = 9'b000000001; // Q7 -> Q0
        9'b100000000 : Q = 9'b000000010; // Q8 -> Q1
        default      : Q = 9'b000000001; // Safe initial state Q0
    endcase
end

endmodule
