module traffic_light_fsm(clk, reset, North, South, East, West);
input reset, clk;
output reg [1:0] North, South, East, West;

localparam [3:0]
    EW_Red      = 4'd0,
    NS_Straight = 4'd1,
    NS_Yellow1  = 4'd2,
    NS_Right    = 4'd3,
    NS_Yellow2  = 4'd4,
    NS_Red      = 4'd5,
    EW_Straight = 4'd6,
    EW_Yellow1  = 4'd7,
    EW_Right    = 4'd8,
    EW_Yellow2  = 4'd9;

reg [31:0] count;
reg [31:0] Time;
reg [7:0] duration;
reg [3:0] curr_state;
reg [3:0] next_state;

localparam CLOCK_FREQ = 50000000;

always@(*)
begin
	next_state=EW_Red;
	duration=5;
	North=2'b00; South=2'b00; East=2'b00; West=2'b00;
	case(curr_state)
		EW_Red:
			begin
				North=2'b00; South=2'b00; East=2'b00; West=2'b00;
				duration=5;
				next_state=NS_Straight;
			end
		NS_Straight:
			begin
				North=2'b10; South=2'b10; East=2'b00; West=2'b00;
				duration=15;
				next_state=NS_Yellow1;
			end
		NS_Yellow1:
			begin
				North=2'b01; South=2'b01; East=2'b00; West=2'b00;
				duration=2;
				next_state=NS_Right;
			end
		NS_Right:
			begin
				North=2'b11; South=2'b11; East=2'b00; West=2'b00;
				duration=10;
				next_state=NS_Yellow2;
			end
		NS_Yellow2:
			begin
				North=2'b01; South=2'b01; East=2'b00; West=2'b00;
				duration=2;
				next_state=NS_Red;
			end
		NS_Red:
			begin
				North=2'b00; South=2'b00; East=2'b00; West=2'b00;
				duration=5;
				next_state=EW_Straight;
			end
		EW_Straight:
			begin
				North=2'b00; South=2'b00; East=2'b10; West=2'b10;
				duration=15;
				next_state=EW_Yellow1;
			end
		EW_Yellow1:
			begin
				North=2'b00; South=2'b00; East=2'b01; West=2'b01;
				duration=2;
				next_state=EW_Right;
			end
		EW_Right:
			begin
				North=2'b00; South=2'b00; East=2'b11; West=2'b11;
				duration=10;
				next_state=EW_Yellow2;
			end
		EW_Yellow2:
			begin
				North=2'b00; South=2'b00; East=2'b01; West=2'b01;
				duration=2;
				next_state=EW_Red;
			end
	endcase
	Time = duration*CLOCK_FREQ;
end

always@(posedge clk)
begin
	if(reset) 
	begin 
		count<=0; 
		curr_state<=EW_Red;
	end
	else
	begin
		if(count<Time-1) count<=count+1;
		else 
		begin 
			count<=0; 
			curr_state<=next_state; 
		end
	end
end

endmodule
