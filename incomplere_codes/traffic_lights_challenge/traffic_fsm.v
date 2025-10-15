module traffic_fsm_moore (
    input clk,
    input rstn,
    input tick,
    output reg [2:0] state_n,
    output reg [2:0] state_e,
    output reg [2:0] state_s,
    output reg [2:0] state_w
);

    localparam R = 3'b001;
    localparam Y = 3'b010;
    localparam G = 3'b100;

    // States: N_G, N_Y, E_G, E_Y, S_G, S_Y, W_G, W_Y
    reg [2:0] current_state;
    reg [3:0] counter;

    // ----------------------------
    // Sequential: state transition
    // ----------------------------
    always @(posedge clk or negedge rstn) begin
        if (!rstn) begin
            current_state <= 3'd0;
            counter <= 4'd0;
        end 
        else begin
		if (tick) begin
		    case (current_state)

		        3'd0: begin  // N_G
		            if (counter == 4) begin
		                current_state <= 3'd1;
		                counter <= 0;
		            end else begin
		                counter <= counter + 1;
		            end
		        end

		        3'd1: begin  // N_Y
		            if (counter == 2) begin
		                current_state <= 3'd2;
		                counter <= 0;
		            end else begin
		                counter <= counter + 1;
		            end
		        end

			??

		        default: begin
		            current_state <= 3'd0;
		            counter <= 0;
		        end

		    endcase
		end
		else begin
			current_state <= current_state;
			counter <= counter;
		end
	end
    end

    // ----------------------------
    // Moore Output: determined by state only
    // ----------------------------
	always @(posedge clk or negedge rstn) begin
	    if (!rstn) begin
		state_n <= R;
		state_e <= R;
		state_s <= R;
		state_w <= R;
	    end else begin
		case (current_state)

		    3'd0: begin
		        state_n <= G;
		        state_e <= R;
		        state_s <= R;
		        state_w <= R;
		    end

		    3'd1: begin
		        state_n <= Y;
		        state_e <= R;
		        state_s <= R;
		        state_w <= R;
		    end

		    ??

		    default: begin
		        state_n <= R;
		        state_e <= R;
		        state_s <= R;
		        state_w <= R;
		    end

		endcase
	    end
	end

endmodule
