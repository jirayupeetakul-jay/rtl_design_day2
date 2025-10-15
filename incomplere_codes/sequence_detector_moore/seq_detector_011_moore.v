module seq_detector_011_moore (
    input  wire clk,
    input  wire rst,
    input  wire din,
    output wire dout
);

    reg [1:0] state, next_state;
    reg       q_dout;

    localparam S0 = 2'b00,
               S1 = 2'b01, 
               S2 = 2'b10,
               S3 = 2'b11;

    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            state <= S0;
            q_dout <= 1'b0;
        end
        else begin
            state  <= next_state;
            q_dout <= q_dout;
        end
    end

    always @(state or din) begin
        case(state)
            //??
        endcase
    end

    always @(state) begin
        case(state)
            //?
        endcase
    end

    assign dout = q_dout;

endmodule