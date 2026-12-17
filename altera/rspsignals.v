// Signal distributor for variant 9.
// Temporal sequence: 1, 3, 3, 2, 2, 1, 1, 1, 2, ...
module rspsignals
(
    Q, Y
);

input [8:0] Q;
output [2:0] Y;
reg [2:0] Y;

always @(Q)
begin
    case (Q)
        9'b000000001 : Y = 3'b010; // Q0: 2 (ninth value)
        9'b000000010 : Y = 3'b010; // Q1: 2 (fifth value)
        9'b000000100 : Y = 3'b001; // Q2: 1 (first value)
        9'b000001000 : Y = 3'b001; // Q3: 1 (sixth value)
        9'b000010000 : Y = 3'b011; // Q4: 3 (second value)
        9'b000100000 : Y = 3'b001; // Q5: 1 (seventh value)
        9'b001000000 : Y = 3'b011; // Q6: 3 (third value)
        9'b010000000 : Y = 3'b001; // Q7: 1 (eighth value)
        9'b100000000 : Y = 3'b010; // Q8: 2 (fourth value)
        default      : Y = 3'b001;
    endcase
end

endmodule
