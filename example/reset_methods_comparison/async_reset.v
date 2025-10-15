`timescale 1ns/1ps

module async_reset (
    input  wire        clk,
    input  wire        rstn,  // active-low async reset
    input  wire [7:0]  d,
    output reg [7:0]   q
);

    always @(posedge clk or negedge rstn) begin
        if (!rstn) begin
            q <= 8'd0;  // asynchronous reset
        end
        else begin
            q <= d;     // normal register update
        end
    end

endmodule
