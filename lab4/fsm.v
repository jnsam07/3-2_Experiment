module fsm (led, clk, clr_n, mode_ext);

output reg [3:0] 	led;
input 				clk, clr_n, mode_ext;

reg [1:0] 			state, next_state;
reg					mode, flag;

parameter TIME = 2'b00;
parameter ALARM = 2'b01;
parameter SW = 2'b10;
parameter TC = 2'b11;

//pulse generator
always @(posedge clk or negedge clr_n)
begin
	if(!clr_n)
		begin
			flag <= 0;
			mode <= 0;
		end
	
	else if(mode_ext ==1 && flag == 0)
		begin
			mode <= 1;
			flag <= 1;
		end

	else if (mode_ext ==0)
		begin
			mode <= 0;
			flag <= 0;
		end
	
	else
		begin
			mode <= 0;
			flag <= flag;
		end
end

/*
이 코드에서 "pulse generator" 부분은 mode_ext 입력을 기반으로 mode 신호를 생성하는 역할을 합니다. 이 부분의 주요 기능은 다음과 같습니다:

버튼 디바운싱(Debouncing):

flag 변수를 사용하여 mode_ext 신호의 변화를 한 번만 감지합니다.
이는 물리적 버튼의 바운싱 현상을 방지하는 데 도움이 됩니다.


모드 전환 감지:

mode_ext가 1이 되고 flag가 0일 때 mode를 1로 설정합니다.
이는 버튼이 처음 눌렸을 때 한 번만 모드 전환을 감지합니다.


리셋 기능:

mode_ext가 0으로 돌아가면 mode와 flag를 모두 0으로 리셋합니다.
이는 다음 버튼 입력을 준비하는 과정입니다.


클리어 신호(clr_n) 처리:

클리어 신호가 활성화되면(clr_n이 0이 되면) mode와 flag를 모두 0으로 초기화합니다.



이 pulse generator는 외부 입력(mode_ext)을 내부 상태 전이에 사용할 수 있는 깨끗한 펄스 신호(mode)로 변환합니다.
이는 FSM(Finite State Machine)의 안정적인 동작을 보장하고, 우연한 모드 전환을 방지하는 데 중요한 역할을 합니다.
*/


// state transition logic
always @(posedge clk or negedge clr_n)
begin
	if(!clr_n) state <= TIME;
	else state <= next_state;
end

// next state combinational logic
always @(state or mode)
begin
	case (state)
		TIME: 	if(mode == 1'b0) next_state <= TIME;
					else next_state <= ALARM;
		
		ALARM: 	if(mode == 1'b0) next_state <= ALARM;
					else next_state <= SW;
		
		SW: 		if(mode == 1'b0) next_state <= SW;
					else next_state <= TC;
		
		TC: 		if(mode == 1'b0) next_state <= TC;
					else next_state <= TIME;
	endcase
end

//generate output logic (l)
always @(state)
begin
	case(state)
		TIME : led <= 4'b0001;
		ALARM : led <= 4'b0010;
		SW : led <= 4'b0100;
		TC : led <= 4'b1000;
	endcase
end
endmodule