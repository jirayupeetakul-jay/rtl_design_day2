`timescale 1ns/1ps

module reg_8b_w_en_2d_par #(
    parameter WIDTH = 8,
    parameter DEPTH = 2
)(
    input  wire              clk,
    input  wire              rstn,
    input  wire              en,
    input  wire [WIDTH-1:0]  d,
    output wire [WIDTH-1:0]  q
);

    reg ?? q_reg ??;
    integer i;

    always @(posedge clk or negedge rstn) begin
        if (!rstn) begin
            for (i = 0; i < DEPTH; i = i + 1) begin
                q_reg[i] <= 0;
	    end
        end 
        else begin
		if (en) begin
		    q_reg[0] <= d;
		    for (i = 1; i < DEPTH; i = i + 1) begin
		        q_reg[i] <= q_reg[i-1];
		    end
		end
		else begin
		    //?	
		end
	end
    end

    //?

endmodule