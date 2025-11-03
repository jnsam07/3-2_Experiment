module lab4 (led, clk, clr_n, mode_ext);

output [3:0] 	led;
input 			clk, clr_n, mode_ext;

/*
// For Simulation
fsm FSM (.led(led), .clk(clk), .clr_n(clr_n), .mode_ext(mode_ext));
*/

// For FPGA programming
wire clk_1hz;
wire mode_ext_n;

fsm FSM (.led(led), .clk(clk_1hz), .clr_n(clr_n), .mode_ext(mode_ext_n));
clk_div CD (.clk_1hz(clk_1hz), .clk(clk), .clr_n(clr_n));
invert_button INV_PB(.n_button(mode_ext_n), .button(mode_ext));

endmodule