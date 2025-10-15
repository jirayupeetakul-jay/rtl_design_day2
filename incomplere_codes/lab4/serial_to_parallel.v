`timescale 1ns/1ps

module serial_to_parallel (
    input  wire        clk,
    input  wire        rstn,
    input  wire        serial_in,
    input  wire        load_done,
    output wire [7:0]  parallel_out
);

    reg [7:0] shift_reg;
    reg [2:0] bit_count;

    always @(posedge clk or negedge rstn) begin
        if (!rstn) begin
            shift_reg <= 8'd0;
            bit_count <= 3'd0;
        end
        else begin
            if (load_done) begin
                shift_reg <= 8'd0;
                bit_count <= 3'd0;
            end
            else begin
                shift_reg[7] <= shift_reg[6];
		??
                shift_reg[0] <= serial_in;

                bit_count <= bit_count + 1'b1;
            end
        end
    end

    assign parallel_out = ??;

endmodule
