`timescale 1ns/1ps

module async_assert_sync_deassert (
    input  wire        clk,
    input  wire        rstn,  // active-low reset
    input  wire [7:0]  d,
    output reg [7:0]   q
);

    always @(posedge clk or negedge rstn) begin
        if (!rstn) begin
            q <= 8'd0;  // asynchronous assert
        end
        else begin
            q <= d;     // synchronous update after deassert
        end
    end

endmodule
