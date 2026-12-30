`timescale 1ns / 1ps

module vga_timing(
        input logic clk, rst,
        output logic pixel_tick, visible, hsync, vsync,
        output logic [9:0] x, y
    );
    
logic [1:0] counter;


// 4:1 Clock prescaler
always_ff @(posedge clk, posedge rst) begin
    if(rst) begin
        counter <= 0;
    end
    else begin
        counter <= counter + 1;
    end
end
    
always_comb begin
    if(counter == 2'b11) begin
        pixel_tick = 1'b1;
    end
    else begin
        pixel_tick = 1'b0;
    end
end

// VGA Pixel counters
always_ff @(posedge clk, posedge rst) begin
    if(rst) begin
        x <= 0;
        y <= 0;
    end
    else if(pixel_tick) begin
        if(x == 10'd799) begin
            if(y == 10'd524) begin
                x <= 0;
                y <= 0;
            end
            else begin
                x <= 0;
                y <= y + 1;
            end
        end
        else begin
            x <= x + 1;
        end
    end
end

assign visible = (x < 10'd640 & y < 10'd480) ? 1 : 0;
assign hsync = (x < 10'd752 & x > 10'd655) ? 0 : 1;
assign vsync = (y < 10'd492 & y > 10'd489) ? 0 : 1;

endmodule
