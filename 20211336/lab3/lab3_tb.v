`timescale 1ns/100ps
module lab3_tb;

reg clk, clr_n, cnt, load;
reg [2:0] num;

wire [7:0] led;
wire [6:0] seg_out;

lab3 UUT (.clk(clk), .clr_n(clr_n), .cnt(cnt), .load(load), .num(num), .led(led), .seg_out(seg_out));

initial
	clk = 0;
	
always 
begin
	#5 clk = ~clk;
end

initial 
begin
	clr_n = 0; cnt = 1; load = 0; num = 3'b110;
	#4 clr_n = 1;
	#70 cnt = 0;
	#20 cnt = 1;
	#30 load = 1;
	#20 load = 0;
end

endmodule
