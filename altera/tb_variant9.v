`timescale 1ns/1ps

module tb_variant9;

reg C;
reg [8:0] D;
wire [2:0] Y;
integer errors;

variant9 dut
(
    .C (C),
    .D (D),
    .Y (Y)
);

task check_state;
    input [8:0] current_state;
    input [8:0] expected_q;
    input [2:0] expected_y;
    begin
        D = current_state;
        #10;
        if ((dut.Q !== expected_q) || (Y !== expected_y))
        begin
            $display("ERROR: D=%b Q=%b (expected %b), Y=%0d (expected %0d)",
                     D, dut.Q, expected_q, Y, expected_y);
            errors = errors + 1;
        end
        else
        begin
            $display("OK: D=%b -> Q=%b -> Y=%0d", D, dut.Q, Y);
        end
    end
endtask

initial
begin
    $dumpfile("variant9.vcd");
    $dumpvars(0, tb_variant9);
    C = 1'b0;
    D = 9'b0;
    errors = 0;

    // Required temporal sequence: 1, 3, 3, 2, 2, 1, 1, 1, 2.
    check_state(9'b000000001, 9'b000000100, 3'd1); // Q0 -> Q2
    check_state(9'b000000100, 9'b000010000, 3'd3); // Q2 -> Q4
    check_state(9'b000010000, 9'b001000000, 3'd3); // Q4 -> Q6
    check_state(9'b001000000, 9'b100000000, 3'd2); // Q6 -> Q8
    check_state(9'b100000000, 9'b000000010, 3'd2); // Q8 -> Q1
    check_state(9'b000000010, 9'b000001000, 3'd1); // Q1 -> Q3
    check_state(9'b000001000, 9'b000100000, 3'd1); // Q3 -> Q5
    check_state(9'b000100000, 9'b010000000, 3'd1); // Q5 -> Q7
    check_state(9'b010000000, 9'b000000001, 3'd2); // Q7 -> Q0

    if (errors == 0)
        $display("TEST PASSED: all 9 states match variant 9.");
    else
        $display("TEST FAILED: %0d error(s).", errors);

    $finish;
end

endmodule
