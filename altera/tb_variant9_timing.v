`timescale 1ns/1ps

module tb_variant9_timing;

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

task check_output;
    input [8:0] current_state;
    input [2:0] expected_y;
    begin
        D = current_state;
        #20;
        if (Y !== expected_y)
        begin
            $display("ERROR: time=%0t D=%b Y=%0d (expected %0d)",
                     $time, D, Y, expected_y);
            errors = errors + 1;
        end
        else
        begin
            $display("OK: time=%0t D=%b -> Y=%0d", $time, D, Y);
        end
    end
endtask

initial
begin
    $dumpfile("variant9_timing.vcd");
    $dumpvars(0, tb_variant9_timing);
    C = 1'b0;
    D = 9'b0;
    errors = 0;

    // Post-fit timing test with SDF delays; settle each state for 20 ns.
    check_output(9'b000000001, 3'd1);
    check_output(9'b000000100, 3'd3);
    check_output(9'b000010000, 3'd3);
    check_output(9'b001000000, 3'd2);
    check_output(9'b100000000, 3'd2);
    check_output(9'b000000010, 3'd1);
    check_output(9'b000001000, 3'd1);
    check_output(9'b000100000, 3'd1);
    check_output(9'b010000000, 3'd2);

    if (errors == 0)
        $display("TIMING TEST PASSED: all 9 outputs match after SDF delays.");
    else
        $display("TIMING TEST FAILED: %0d error(s).", errors);

    $finish;
end

endmodule
