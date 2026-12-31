`timescale 1ns / 1ps

module top(
        input logic clk, btnC,
        output logic [3:0] vgaRed, vgaGreen, vgaBlue,
        output logic Hsync, Vsync
    );

logic visible;
logic [9:0] x;

vga_timing a0 (
    .clk(clk),
    .rst(btnC),
    .pixel_tick(),
    .visible(visible),
    .hsync(Hsync),
    .vsync(Vsync),
    .x(x),
    .y()
);

color_bars a1 (
    .x(x),
    .visible(visible),
    .red(vgaRed),
    .green(vgaGreen),
    .blue(vgaBlue)
);
  
endmodule
