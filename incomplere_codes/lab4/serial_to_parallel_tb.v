`timescale 1ns/1ps

module serial_to_parallel_tb();

    reg clk;
    reg rstn;
    reg serial_in;
    reg load_done;
    wire [7:0] parallel_out;

    serial_to_parallel dut (
        .clk(clk),
        .rstn(rstn),
        .serial_in(serial_in),
        .load_done(load_done),
        .parallel_out(parallel_out)
    );

    // Clock generation
    initial clk = 0;
    always #5 clk = ~clk;  // 100 MHz

    initial begin
        $dumpfile("serial_to_parallel_tb.vcd");
        $dumpvars(0, serial_to_parallel_tb);

        // Initialize
        rstn = 0;
        serial_in = 0;
        load_done = 0;

        #12 rstn = 1;

        // Send 8-bit serial data 10110011
        #10 serial_in = 1;
        #10 serial_in = 1;
        #10 serial_in = 0;
        #10 serial_in = 0;
        #10 serial_in = 1;
        #10 serial_in = 1;
        #10 serial_in = 0;
        #10 serial_in = 1;

        // Wait 1 cycle
        #10 serial_in = 0;

        // Trigger load_done to reset shift register
        #10 load_done = 1;
        #10 load_done = 0;

        // Send another 8-bit serial data 01101001
        #10 serial_in = 1;
        #10 serial_in = 0;
        #10 serial_in = 0;
        #10 serial_in = 1;
        #10 serial_in = 0;
        #10 serial_in = 1;
        #10 serial_in = 1;
        #10 serial_in = 0;

        // End simulation
        #20 $finish;
    end

endmodule
