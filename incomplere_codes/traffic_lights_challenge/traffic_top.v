module traffic_top (
    input clk,
    input rstn,
    output [2:0] north,
    output [2:0] east,
    output [2:0] south,
    output [2:0] west
);
    wire ??
    timer_1s u_timer(.clk(clk), 
		     .rstn(rstn), 
		     .tick(??));

    traffic_fsm u_fsm(.clk(clk), 
		      .rstn(rstn), 
		      .tick(??),
                      .state_n(north), 
		      .state_e(east), 
		      .state_s(south),
		      .state_w(west));
endmodule
