`timescale 1ns/100ps // I 
module lab2_tb; // II 
reg clk, clr_n, select; // III 
wire [6:0] seg_out; // IV 
// instantiate the Unit Under Test (UUT) 
lab2 UUT(.clk(clk), .clr_n(clr_n), .select(select), .seg_out(seg_out)); //V 
initial 
 clk = 1'b0; 
always begin 
 #5 clk = ~ clk; // VI 
end 
initial 
begin 
 clr_n = 1'b0; //VII 
 #4 clr_n = 1'b1; 
end 
initial 
begin 
 select = 1'b1; 
 #20 select = 1'b0; 
 #20 select = 1'b1; 
 #20 select = 1'b0; 
 #40 select = 1'b1; 
 #40 select = 1'b0; 
 #20 select = 1'b1; 
end 
endmodule
