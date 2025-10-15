`timescale 1ns/1ps

module full_adder_128bit_tb;

    reg  [127:0] A;
    reg  [127:0] B;
    reg          Cin;
    wire [127:0] Sum;
    wire         Cout;

    full_adder_128bit uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin
        $dumpfile("full_adder_128bit_tb.vcd");
        $dumpvars(0, full_adder_128bit_tb);

        // Test case 1: all zeros
        A = 128'b0; 
	B = 128'b0; 
	Cin = 1'b0;
        #10;

        // Test case 2: all ones
        A = {128{1'b1}}; 
	B = {128{1'b1}}; 
	Cin = 1'b0;
        #10;

        // Test case 3: random values
        repeat (5) begin
            A = 128;
            B = 256;
            Cin = $random % 2;
            #10;
        end

        $finish;
    end

    initial begin
        $monitor("Time=%0t | A=%h B=%h Cin=%b | Sum=%h Cout=%b", 
                 $time, A, B, Cin, Sum, Cout);
    end

endmodule
