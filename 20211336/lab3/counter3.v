module counter3(clk, clr_n, cnt, load, num, qout);
input clk, clr_n, cnt, load;
input [2:0] num;
output [2:0] qout;
reg [2:0] qout;

always @(posedge clk or negedge clr_n)
begin
	if(!clr_n) 
		qout <= 3'b000;
	else if(load) 
		qout <= num;
	else if(cnt) 
		qout <= qout + 1'b1;
	else
		qout <= qout;
end

endmodule
