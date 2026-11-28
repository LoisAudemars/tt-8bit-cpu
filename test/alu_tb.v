
`timescale 1ns/1ps

module alu_tb;

    reg  [7:0] A;
    reg  [7:0] B;
    reg  [2:0] opcode;

    wire [7:0] Y;
    wire zero;
    wire carry;
    wire overflow;

    integer errors;

    alu uut (
        .A(A),
        .B(B),
        .opcode(opcode),
        .Y(Y),
        .zero(zero),
        .carry(carry),
        .overflow(overflow)
    );

    task check;
        input [2:0] op;
        input [7:0] a;
        input [7:0] b;
        input [7:0] expected_y;
        input expected_carry;
        input expected_overflow;
        input expected_zero;

        begin
            opcode = op;
            A = a;
            B = b;

            #10;

            if (Y !== expected_y ||
                carry !== expected_carry ||
                overflow !== expected_overflow ||
                zero !== expected_zero) begin

                $display("FAIL: op=%b A=%h B=%h",
                    op, a, b);

                $display("Expected: Y=%h C=%b V=%b Z=%b",
                    expected_y, expected_carry,
                    expected_overflow, expected_zero);

                $display("Got:      Y=%h C=%b V=%b Z=%b",
                    Y, carry, overflow, zero);

                errors = errors + 1;
            end
            else begin
                $display("PASS: op=%b A=%h B=%h Y=%h C=%b V=%b Z=%b",
                    op, a, b, Y, carry, overflow, zero);
            end
        end
    endtask

    initial begin

        errors = 0;

        $dumpfile("alu.vcd");
        $dumpvars(0, alu_tb);

        // ADD
        check(3'b000, 8'h05, 8'h03, 8'h08, 0, 0, 0);
        check(3'b000, 8'hFF, 8'h01, 8'h00, 1, 0, 1);
        check(3'b000, 8'h7F, 8'h01, 8'h80, 0, 1, 0);
        check(3'b000, 8'h80, 8'h80, 8'h00, 1, 1, 1);

        // SUB
        check(3'b001, 8'h05, 8'h03, 8'h02, 1, 0, 0);
        check(3'b001, 8'h03, 8'h05, 8'hFE, 0, 0, 0);
        check(3'b001, 8'h80, 8'h01, 8'h7F, 1, 1, 0);
        check(3'b001, 8'h7F, 8'hFF, 8'h80, 0, 1, 0);
        check(3'b001, 8'h55, 8'h55, 8'h00, 1, 0, 1);

        // AND
        check(3'b010, 8'hF0, 8'h0F, 8'h00, 0, 0, 1);

        // OR
        check(3'b011, 8'hF0, 8'h0F, 8'hFF, 0, 0, 0);

        // XOR
        check(3'b100, 8'hAA, 8'hFF, 8'h55, 0, 0, 0);

        // NOT
        check(3'b101, 8'h00, 8'h00, 8'hFF, 0, 0, 0);

        // PASS A
        check(3'b110, 8'h42, 8'h00, 8'h42, 0, 0, 0);

        // PASS B
        check(3'b111, 8'h00, 8'h99, 8'h99, 0, 0, 0);

        // Summary
        $display("");
        $display("----------------------------");

        if (errors == 0)
            $display("ALL TESTS PASSED!");
        else
            $fatal(1, "FAILED: %0d errors", errors);

        $display("----------------------------");

        $finish;
    end

endmodule
