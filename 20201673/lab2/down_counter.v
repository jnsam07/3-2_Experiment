module down_counter (
    input clk,           // 클럭 신호
    input clr_n,        // 비활성화 신호 (0일 때 초기화)
    output reg [3:0] down_count // 4비트 카운트 출력
);
    always @(posedge clk or negedge clr_n) begin
        if (!clr_n)
            down_count <= 4'b1111; // 초기값 설정 (15)
        else if (down_count > 0)
            down_count <= down_count - 1; // 카운트 감소
    end
endmodule
