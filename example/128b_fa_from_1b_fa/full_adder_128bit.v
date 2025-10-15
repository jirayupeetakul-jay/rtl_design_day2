module full_adder_128bit (
    input  wire [127:0] A,
    input  wire [127:0] B,
    input  wire         Cin,
    output wire [127:0] Sum,
    output wire         Cout
);
    wire [127:0] carry;

    // Instantiate first bit separately for Cin
    full_adder_1bit fa0(.a(A[0]), .b(B[0]),. cin(Cin), .sum(Sum[0]), .cout(carry[0]));

    // Generate loop for bits 1 to 127
    genvar i;
    generate
        for (i = 1; i < 128; i = i + 1) begin : FA_LOOP
            full_adder_1bit fa1_127(.a(A[i]), .b(B[i]), .cin(carry[i-1]), .sum(Sum[i]), .cout(carry[i]));
        end
    endgenerate

    assign Cout = carry[127];
endmodule
