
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

    // =====================================================
    // GF180MCU 512x8 SRAM
    // =====================================================

    wire [7:0] sram_q;

    gf180mcu_ocd_ip_sram__sram512x8m8wm1 my_sram (
        .CLK  (clk),
        .CEN  (1'b0),
        .GWEN (1'b1),
        .WEN  (8'hFF),
        .A    (9'b0),
        .D    (8'b0),
        .Q    (sram_q)
    );

    // Unused signals
    wire _unused = &{ena, clk, rst_n, zero, carry, overflow, 1'b0};

endmodule

`default_nettype wire
