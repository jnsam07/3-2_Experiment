module lab3 (clk, clr_n, cnt, load, num, led, seg_out);

input clk, clr_n, cnt, load;
input [2:0] num;
output [7:0] led;
output [6:0] seg_out;
wire [2:0] w_qout;

/*
counter3 CNTR (.clk(clk), .clr_n(clr_n), .cnt(cnt), .load(load), .num(num), .qout(w_qout));
decoder3x8 DEC (.qout(w_qout), .led(led));
bin7seg LED (.qout({1'b0, w_qout}), .seg_out(seg_out));
*/

wire clk_1hz;
clk_div CDIV(.clk(clk), .clr_n(clr_n), .clk_1hz(clk_1hz));
counter3 CNTR (.clk(clk_1hz), .clr_n(clr_n), .cnt(cnt), .load(load), .num(num), .qout(w_qout));
decoder3x8 DEC (.qout(w_qout), .led(led));
bin7seg LED (.qout({1'b0, w_qout}), .seg_out(seg_out));

endmodule