`timescale 1ns/1ps

module reset_compare_metastable_tb;

    reg clk;
    reg rstn;
    reg [7:0] d;
    wire [7:0] q_sync;
    wire [7:0] q_async_assert;
    wire [7:0] q_async;

    // Instantiate DUTs
    async_reset u_async (
        .clk(clk),
        .rstn(rstn),
        .d(d),
        .q(q_async)
    );

    sync_reset u_sync (
        .clk(clk),
        .rstn(rstn),
        .d(d),
        .q(q_sync)
    );

    async_assert_sync_deassert u_async_assert (
        .clk(clk),
        .rstn(rstn),
        .d(d),
        .q(q_async_assert)
    );

    // Clock generation
    initial clk = 0;
    always #5 clk = ~clk;  // 100 MHz

    // Test sequence
    initial begin
        $dumpfile("reset_compare_metastable_tb.vcd");
        $dumpvars(0, reset_compare_metastable_tb);

        d = 8'd0;
        rstn = 0;   // assert all resets
        #12 rstn = 1;

        // Apply data
        d = 8'hA5; #10;
        d = 8'h5A; #10;
        d = 8'hFF; #10;

        // Simulate metastability for async reset
        #4 rstn = 0;  // assert reset near clock edge
        #2 rstn = 1;  // deassert quickly → potential metastable state
        #10;

        // Repeat another toggle
        #6 rstn = 0;
        #3 rstn = 1;
        #10;

        // Normal data after metastable event
        d = 8'h11; #10;
        d = 8'h22; #10;
        d = 8'h33; #10;

        $finish;
    end

endmodule
