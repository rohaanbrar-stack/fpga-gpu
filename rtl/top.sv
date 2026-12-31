`timescale 1ns / 1ps

module top(
        input logic clk, btnC,
        output logic [3:0] vgaRed, vgaGreen, vgaBlue,
        output logic Hsync, Vsync
    );

logic visible, hsync, vsync;
logic [9:0] x, y;
logic [7:0] rd_data;
logic [16:0] rd_addr;

vga_timing a0 (
    .clk(clk),
    .rst(btnC),
    .pixel_tick(),
    .visible(visible),
    .hsync(hsync),
    .vsync(vsync),
    .x(x),
    .y(y)
);

framebuffer a1 (
    .clk(clk),
    .rd_addr(rd_addr),
    .rd_data(rd_data)
);

fb_display a2 (
    .clk(clk),
    .hsync_in(hsync),
    .vsync_in(vsync),
    .visible_in(visible),
    .x(x),
    .y(y),
    .rd_data(rd_data),
    .rd_addr(rd_addr),
    .hsync_out(Hsync),
    .vsync_out(Vsync),
    .red(vgaRed),
    .green(vgaGreen),
    .blue(vgaBlue)
);
  
endmodule
