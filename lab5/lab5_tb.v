`timescale 1ns/100ps

module lab5_tb;

reg clr_n, clk, load;
reg [3:0] num;
reg [2:0] sel;
wire [6:0] 	seg_h1, seg_h0, seg_m1, seg_m0, seg_s1, seg_s0;
wire [1:0]	hour1;
wire [2:0]	minute1, sec1;
wire [3:0]	hour0, minute0, sec0;		
wire			load_cmd;

lab5 DUT(
.seg_h1(seg_h1), .seg_h0(seg_h0), .seg_m1(seg_m1), .seg_m0(seg_m0), .seg_s1(seg_s1), .seg_s0(seg_s0),
.clk(clk), .clr_n(clr_n), .load(load), .num(num), .sel(sel)
);

lab5 UUT (    
    .clk(clk), .clr_n(clr_n), .load(load), .num(num), .sel(sel)
);

assign load_cmd = UUT.DCLOCK.load_cmd;
assign hour1 = UUT.DCLOCK.hour1;
assign hour0 = UUT.DCLOCK.hour0;
assign minute1 = UUT.DCLOCK.minute1;
assign minute0 = UUT.DCLOCK.minute0;
assign sec1 = UUT.DCLOCK.sec1;
assign sec0 = UUT.DCLOCK.sec0;

initial
clk = 1'b0;
always begin
	#5 clk = ~clk;
end
initial begin
	clr_n = 1'b0;
	#4 clr_n = 1'b1;
end
initial begin
	load = 1'b0;
	num = 4'b0000;
	sel = 3'b000;
	#30 load = 1'b1;
	#25 load = 1'b0; sel = 3'b000; num =4'b0111; 
	#25 load = 1'b1;
	
	#25 load = 1'b0; sel = 3'b001; num =4'b0100; 
	#25 load = 1'b1;

	#25 load = 1'b0; sel = 3'b010; num =4'b0101; 
	#25 load = 1'b1;
	
	#25 load = 1'b0; sel = 3'b011; num =4'b0011; 
	#25 load = 1'b1;
	
	#25 load = 1'b0; sel = 3'b100; num =4'b0111; 
	#25 load = 1'b1;
	
	#25 load = 1'b0; sel = 3'b101; num =4'b0001; 
	#25 load = 1'b1;
end

endmodule