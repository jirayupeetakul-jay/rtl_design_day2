`timescale 1ns/1ps

module up_down_cnt (
    input  wire        clk,
    input  wire        rstn,
    input  wire [7:0]  max_cnt,
    input  wire        up_down_flag,  // 1 = count up, 0 = count down
    input  wire        load_flag,     // 1 = load max_cnt
    input  wire        go,            // 1 = enable count
    output wire [7:0]  cnt
);

    reg [7:0] cnt_reg;

    always @(posedge clk or negedge rstn) begin
        if (!rstn) begin
            cnt_reg <= 8'd0;
        end
        else begin
            if (load_flag) begin
                cnt_reg <= max_cnt;
            end
            else begin
                ??
                    if (up_down_flag) begin
                        cnt_reg <= ??
                    end
                    else begin
                        cnt_reg <= ??
                    end
                ??
            end
        end
    end

    ??

endmodule
