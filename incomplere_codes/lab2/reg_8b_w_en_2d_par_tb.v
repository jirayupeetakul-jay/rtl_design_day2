`timescale 1ns/1ps

module reg_8b_w_en_2d_par_tb;
    parameter WIDTH = 8;
    parameter DEPTH = 2;

    reg clk;
    reg rstn;
    reg en;
    reg  [WIDTH-1:0] d;
    wire [WIDTH-1:0] q;

    reg_8b_w_en_2d_par #(
        .WIDTH(WIDTH),
        .DEPTH(DEPTH)
    ) dut (
        .clk(clk),
        .rstn(rstn),
        .en(en),
        .d(d),
        .q(q)
    );

    // -------- Clock Generation --------
    initial clk = 0;
    always #5 clk = ~clk;  // 100 MHz

    // -------- Test Sequence --------
    initial begin
        $dumpfile("reg_8b_w_en_2d_par_tb.vcd");
        $dumpvars(0, reg_8b_w_en_2d_par_tb);

        rstn = 0;
        en   = 0;
        d    = 0;

        #10 rstn = 1;

        // Test 1: en=0 (no update)
        #10 d = 8'hAA; en = 0;

        // Test 2: en=1 (load data)
        #10 en = 1;

        // Test 3: change data while en=1
        #10 d = 8'h55;

        // Test 4: disable enable
        #10 en = 0; d = 8'hFF;

        // Test 5: re-enable
        #10 en = 1;

        // End simulation
        #20 $finish;
    end

endmodule
