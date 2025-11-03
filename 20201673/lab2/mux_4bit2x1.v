module mux_4bit2x1 (
    input [3:0] up_count,
    input [3:0] down_count,
    input select,
    output reg [3:0] mux_out
);
    always @(*) begin
        case (select)
            1'b0: mux_out <= up_count;   // select가 0이면 up_count 선택
            1'b1: mux_out <= down_count; // select가 1이면 down_count 선택
            default: mux_out <= 4'b0000; // 기본값
        endcase
    end
endmodule