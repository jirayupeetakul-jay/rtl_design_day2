`timescale 1ns/1ps

module register_tb;

    // -----------------------------------------------------
    // 1. Testbench signals
    // -----------------------------------------------------
    reg          clk;
    reg          rstn;
    reg  [8-1:0] d;
    wire [8-1:0] q;

    // -----------------------------------------------------
    // 2. Instantiate DUT (Device Under Test)
    // -----------------------------------------------------
    register dut (
        .clk (clk),
        .rstn (rstn),
        .d (d),
        .q (q)
    );

    // -----------------------------------------------------
    // 3. Clock generation (period = 10 ns)
    // -----------------------------------------------------
    always #5 clk = ~clk;

    // -----------------------------------------------------
    // 4. Stimulus
    // -----------------------------------------------------
    initial begin
        // Simulation waveform dump
        $dumpfile("register_tb.vcd");
        $dumpvars(0, register_tb);

        // Initial values
        clk  = 0;
        rstn = 0;
        d    = 8'h00;

        // Apply reset
        #12;
        rstn = 1;  // release reset

        // Apply some input patterns
        #10 d = 8'hA5;
        #10 d = 8'h5A;
        #10 d = 8'hFF;
        #10 d = 8'h00;

        // Re-assert reset to check reset behavior
        #10 rstn = 0;
        #10 rstn = 1;

        // Continue for a few more cycles
        #10 d = 8'h3C;
        #10 d = 8'hC3;

        // Finish simulation
        #20 $finish;
    end

    // -----------------------------------------------------
    // 5. Monitor output
    // -----------------------------------------------------
    initial begin
        $display("Time(ns)\trstn\td\tq");
        $monitor("%t\t%b\t%h\t%h", $time, rstn, d, q);
    end

endmodule
