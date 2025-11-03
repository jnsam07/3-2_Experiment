module lab5 (seg_h1, seg_h0, seg_m1, seg_m0, seg_s1, seg_s0, clk, clr_n, load, num, sel);

output [6:0]		seg_h1, seg_h0, seg_m1, seg_m0, seg_s1, seg_s0;
input 				clk, clr_n, load;
input [3:0]			num;
input [2:0]			sel;
wire [3:0]			w_h1, w_h0, w_m1, w_m0, w_s1, w_s0;

// FOR SIMULATION 
/*
clock DCLOCK (.h1(w_h1), .h0(w_h0), .m1(w_m1), .m0(w_m0), .s1(w_s1), .s0(w_s0), .clr_n(clr_n), .clk(clk), .load(load), .num(num), .sel(sel));
bin7seg HOUR1(.seg_out(seg_h1), .qout(w_h1));
bin7seg HOUR0(.seg_out(seg_h0), .qout(w_h0));
bin7seg MINUTE1(.seg_out(seg_m1), .qout(w_m1));
bin7seg MINUTE0(.seg_out(seg_m0), .qout(w_m0));
bin7seg SEC1(.seg_out(seg_s1), .qout(w_s1));
bin7seg SEC0(.seg_out(seg_s0), .qout(w_s0));
*/

// FOR FPGA SIMULATION

wire clk_1hz;
wire load_n;
clk_div DIV (.clk_1hz(clk_1hz), .clk(clk), .clr_n(clr_n));
clock DCLOCK (.h1(w_h1), .h0(w_h0), .m1(w_m1), .m0(w_m0), .s1(w_s1), .s0(w_s0), .clr_n(clr_n), .clk(clk_1hz), .load(load_n), .num(num), .sel(sel));
invert_button INV (.n_button(load_n), .button(load));
bin7seg HOUR1(.seg_out(seg_h1), .qout(w_h1));
bin7seg HOUR0(.seg_out(seg_h0), .qout(w_h0));
bin7seg MINUTE1(.seg_out(seg_m1), .qout(w_m1));
bin7seg MONUTE0(.seg_out(seg_m0), .qout(w_m0));
bin7seg SEC1(.seg_out(seg_s1), .qout(w_s1));
bin7seg SEC0(.seg_out(seg_s0), .qout(w_s0));

endmodule
