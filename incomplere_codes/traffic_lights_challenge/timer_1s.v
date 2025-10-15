module timer_1s (
    input clk,        // Clock
    input rstn,       // Active-low reset
    output reg tick   // Pulse every 1 second
);
    parameter CLK_FREQ = 10; //Let say this is 1 sec tick
    reg [26:0] cnt;

    always @(posedge clk or negedge rstn) begin
        if (!rstn) begin
            cnt <= 0;
            tick <= 0;
        end 
	else begin
	 	if (cnt == CLK_FREQ-1) begin
		    cnt <= 0;
		    tick <= 1;
		end 
		else begin
		    cnt <= cnt + 1;
		    tick <= 0;
		end
	end
    end
endmodule
