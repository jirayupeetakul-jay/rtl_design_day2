`timescale 1ns/1ps

module up_down_cnt_tb;

    reg clk;
    reg rstn;
    reg [7:0] max_cnt;
    reg up_down_flag;
    reg load_flag;
    reg go;
    wire [7:0] cnt;

    up_down_cnt dut (
        .clk(clk),
        .rstn(rstn),
        .max_cnt(max_cnt),
        .up_down_flag(up_down_flag),
        .load_flag(load_flag),
        .go(go),
        .cnt(cnt)
    );

    // -------- Clock generation --------
    initial clk = 0;
    always #5 clk = ~clk;  // 100 MHz clock

    // -------- Test sequence --------
    initial begin
        $dumpfile("up_down_cnt_tb.vcd");
        $dumpvars(0, up_down_cnt_tb);

        rstn = 0;
        go = 0;
        load_flag = 0;
        up_down_flag = 1;
        max_cnt = 8'd10;

        #12 rstn = 1;

        // Load value
        #10 load_flag = 1;
        #10 load_flag = 0;

        // Count up
        go = 1;
        up_down_flag = 1;
        #60;

        // Stop counting
        go = 0;
        #20;

        // Count down
        go = 1;
        up_down_flag = 0;
        #60;

        // 5️⃣ Reload new max value
        go = 0;
        max_cnt = 8'd200;
        #10 load_flag = 1;
        #10 load_flag = 0;
        go = 1;
        up_down_flag = 1;
        #50;

        // End simulation
        #20 $finish;
    end

endmodule
