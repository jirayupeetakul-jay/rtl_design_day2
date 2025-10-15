`timescale 1ns/1ps
module traffic_top_tb;
    reg clk = 0;
    reg rstn = 0;
    wire [2:0] north, east, south, west;

    traffic_top uut(.clk(clk), .rstn(rstn),
                    .north(north), .east(east), .south(south), .west(west));

    always #5 clk = ~clk; // 100MHz clock -> 10ns period

    initial begin
        $dumpfile("traffic_top.vcd");
        $dumpvars(0, traffic_top_tb);
        $monitor("Time=%0t | N=%b E=%b S=%b W=%b", $time, north, east, south, west);

        rstn = 0;
        #20 rstn = 1;
        #10000 $finish;
    end
endmodule
