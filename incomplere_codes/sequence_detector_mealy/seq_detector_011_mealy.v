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
            //??
        endcase
    end

    always @(state or din) begin
        case(state)
            //?
        endcase
    end

    assign dout = q_dout;

endmodule