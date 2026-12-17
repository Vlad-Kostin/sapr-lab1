// Top-level structural description: two blocks connected by Q[8:0].
module variant9
(
    C, D, Y
);

input C;
input [8:0] D;
output [2:0] Y;
wire [8:0] Q;

shift_left2 register_block
(
    .C (C),
    .R (1'b0),
    .D (D),
    .Q (Q)
);

rspsignals distributor_block
(
    .Q (Q),
    .Y (Y)
);

endmodule
