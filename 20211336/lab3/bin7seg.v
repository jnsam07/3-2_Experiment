module bin7seg(qout, seg_out);
input [2:0] qout;
output [6:0] seg_out;
reg [6:0] seg_out;

always@(qout) begin
	case(qout)
	   3'b000 : seg_out <= 7'b100_0000; //0
	   3'b001 : seg_out <= 7'b111_1001; //1
	   3'b010 : seg_out <= 7'b010_0100; //2
	   3'b011 : seg_out <= 7'b011_0000; //3
	   3'b100 : seg_out <= 7'b001_1001; //4
	   3'b101 : seg_out <= 7'b001_0010; //5
	   3'b110 : seg_out <= 7'b000_0010; //6
	   3'b111 : seg_out <= 7'b101_1000; //7
		default : seg_out <= 7'b100_0000;
	endcase
end

endmodule