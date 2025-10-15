`timescale 1ns/1ps

module sync_reset (
    input  wire        clk,
    input  wire        rstn,  // active-low synchronous reset
    input  wire [7:0]  d,
    output reg [7:0]   q
);

    always @(posedge clk) begin
        if (!rstn) begin
            q <= 8'd0;
        end
        else begin
            q <= d;
        end
    end

endmodule