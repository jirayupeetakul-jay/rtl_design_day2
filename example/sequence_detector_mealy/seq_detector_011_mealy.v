module seq_detector_011_mealy (
    input  wire clk,
    input  wire rst,
    input  wire din,
    output wire dout
);

    reg [1:0] state, next_state;
    reg       q_dout;

    localparam S0 = 2'b00,
               S1 = 2'b01, 
               S2 = 2'b10;

    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            state <= S0;
        end
        else begin
            state <= next_state;
        end
    end

    always @(state or din) begin
        case(state)
            S0: next_state = (din == 1'b0) ? S1 : S0;
            S1: next_state = (din == 1'b1) ? S2 : S1;
            S2: next_state = (din == 1'b1) ? S1 : S1;
            default: next_state = S0;
        endcase
    end

    always @(state or din) begin
        case(state)
            S2: q_dout = (din == 1'b1) ? 1'b1 : 1'b0;
            default: q_dout = 1'b0;
        endcase
    end

    assign dout = q_dout;

endmodule