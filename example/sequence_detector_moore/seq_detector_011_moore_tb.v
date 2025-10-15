`timescale 1ns/1ps

module seq_detector_011_moore_tb;

    reg clk;
    reg rst;
    reg din;
    wire dout;

    seq_detector_011_moore uut (
        .clk(clk),
        .rst(rst),
        .din(din),
        .dout(dout)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
	$dumpfile("seq_detector_011_moore_tb.vcd");
        $dumpvars(1, seq_detector_011_moore_tb);

        rst = 0;  
        din = 0;
        #20 rst = 1;  // Release reset after 20ns
    end

    initial begin
        #30;  // Wait for reset to take effect
        
        din = 0; #20;  // Input 0
        din = 1; #20;  // Input 1  
        din = 1; #20;  // Input 1 (should detect 011)
        
        #20;
        din = 0; #20;
        din = 1; #20;
        din = 1; #20;
        din = 0; #20;
        
        #20 rst = 0;   // Assert reset
        #20 rst = 1;   // Release reset
        #20;
        
        din = 0; #20;
        din = 1; #20;
        din = 1; #20;
        
        #50 $display("Simulation completed!");
        #50 $finish;
    end

    wire [1:0] state_debug;
    assign state_debug = uut.state;
    
    initial begin
        $display("Time\tclk\trst\tdin\tstate\tdout");
        $display("=======================================");
        $monitor("%0t\t%b\t%b\t%b\t%b\t%b", 
                 $time, clk, rst, din, state_debug, dout);
    end

endmodule