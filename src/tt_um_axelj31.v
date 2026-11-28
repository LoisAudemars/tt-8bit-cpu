
/*
 * Copyright (c) 2026 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_axelj31 (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);

    wire [7:0] Y;
    wire zero;
    wire carry;
    wire overflow;

    // A and B connected directly to the physical pins
    // Opcode fixed to 000 (example: ADD)
    alu my_alu (
        .A(ui_in),
        .B(uio_in),
        .opcode(3'b000),
        .Y(Y),
        .zero(zero),
        .carry(carry),
        .overflow(overflow)
    );

    // Connect ALU result to dedicated output pins
    assign uo_out = Y;

    // Configure all bidirectional pins as inputs
    assign uio_out = 8'b00000000;
    assign uio_oe  = 8'b00000000;

    // Unused signals
    wire _unused = &{ena, clk, rst_n, zero, carry, overflow, 1'b0};

endmodule

`default_nettype wire
