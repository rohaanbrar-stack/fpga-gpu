`timescale 1ns / 1ps

module color_bars(
        input logic [9:0] x,
        input logic visible,
        output logic [3:0] red, green, blue
    );
    
always_comb begin
    if(visible == 0) begin
        red = 0;
        green = 0;
        blue = 0;
    end
    else if(x < 80) begin
        red = 15;
        green = 15;
        blue = 15;
    end
    else if(x < 160) begin
        red = 15;
        green = 15;
        blue = 0;
    end
    else if(x < 240) begin
        red = 0;
        green = 15;
        blue = 15;
    end
    else if(x < 320) begin
        red = 0;
        green = 15;
        blue = 0;
    end
    else if(x < 400) begin
        red = 15;
        green = 0;
        blue = 15;
    end
    else if(x < 480) begin
        red = 15;
        green = 0;
        blue = 0;
    end
    else if(x < 560) begin
        red = 0;
        green = 0;
        blue = 15;
    end
    else if(x < 640) begin
        red = 0;
        green = 0;
        blue = 0;
    end
    else begin
        red = 0;
        green = 0;
        blue = 0;
    end
end
    
endmodule
