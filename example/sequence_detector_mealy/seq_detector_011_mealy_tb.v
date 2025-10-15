`timescale 1ns/1ps

module seq_detector_011_mealy_tb;

    reg clk;
    reg rst;
    reg din;
    wire dout;

    seq_detector_011_mealy uut (
        .clk(clk),
        .rst(rst),
        .din(din),
        .dout(dout)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("seq_detector_011_mealy_tb.vcd");
        $dumpvars(0, seq_detector_011_mealy_tb);
    end

    initial begin
        rst = 0;  
        din = 0;
        #20 rst = 1;
    end

    initial begin
        #30;
        
        din = 0; #20;  // 0 -> S1
        din = 1; #20;  // 01 -> S2  
        din = 1; #20;  // 011 -> dout=1 (Mealy)
        
        #20;
        din = 0; #20;  // 0 -> S1
        din = 1; #20;  // 01 -> S2
        din = 1; #20;  // 011 -> dout=1
        
        #20 rst = 0;
        #20 rst = 1;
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