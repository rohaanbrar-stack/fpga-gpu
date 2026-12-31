`timescale 1ns / 1ps

module framebuffer(
        input logic clk, 
        input logic [16:0] rd_addr,
        output logic [7:0] rd_data
    );
    
(* ram_style = "block" *)
logic [7:0] mem [76799:0];
initial $readmemh("pattern.mem", mem);

always_ff @(posedge clk) begin
    rd_data <= mem[rd_addr];
end

endmodule
