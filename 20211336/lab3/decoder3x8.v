module decoder3x8(qout, led);
input [2:0] qout;
output [7:0] led;
reg [7:0] led;

always @(*) begin
	case (qout)
		3'b000 : led <= 8'b00000001;
		3'b001 : led <= 8'b00000010;
		3'b010 : led <= 8'b00000100;
		3'b011 : led <= 8'b00001000;
		3'b100 : led <= 8'b00010000;
		3'b101 : led <= 8'b00100000;
		3'b110 : led <= 8'b01000000;
		3'b111 : led <= 8'b10000000;
		default : led <= 8'b00000000;
	endcase
end

endmodule
