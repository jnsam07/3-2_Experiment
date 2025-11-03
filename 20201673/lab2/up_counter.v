module up_counter (
    input clk,           // 클럭 신호
    input clr_n,        // 비활성화 신호 (0일 때 초기화)
    output reg [3:0] up_count // 4비트 카운트 출력
);
    always @(posedge clk or negedge clr_n) begin
        if (!clr_n)
            up_count <= 4'b0000; // 초기값 설정 (0)
        else if (up_count < 4'b1111)
            up_count <= up_count + 1; // 카운트 증가
    end
endmodule
