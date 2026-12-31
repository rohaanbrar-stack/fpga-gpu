`timescale 1ns / 1ps

module fb_display(
        input  logic clk, hsync_in, vsync_in, visible_in,
        input logic [9:0] x, y,
        input  logic [7:0] rd_data,
        output logic [16:0] rd_addr,
        output logic hsync_out, vsync_out,
        output logic [3:0] red, green, blue
    );

logic hsync, vsync, visible;

// Sync delay
always_ff @(posedge clk) begin
    hsync <= hsync_in;
    vsync <= vsync_in;
    visible <= visible_in;
end
    
// VGA color output
always_comb begin
    if(visible == 0) begin
        red = 0;
        green = 0;
        blue = 0;
    end
    else begin
        red = {rd_data[7:5], rd_data[7]};
        green = {rd_data[4:2], rd_data[4]};
        blue = {rd_data[1:0], rd_data[1:0]};
    end
end
  
assign hsync_out = hsync;
assign vsync_out = vsync;

// Memory pixel color locator
assign rd_addr = ((y >> 1) * 320) + (x >> 1);
    
endmodule
