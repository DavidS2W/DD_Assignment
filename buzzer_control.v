module buzzer_control #(
parameter integer togglecycle = 25000,  
parameter integer pulsecycle = 10000000 
)(
input  wire clk,        
input  wire reset,   //active low
input  wire enable,   // 1 = sound, 0 =mute
input  wire moving,   // 1 = gate moving
output reg  buzzer_out, // signal wire to buzzer
output wire beep_gate   // 1 = beeping 
);

reg [24:0] tone_cnt;
reg [24:0] pulse_cnt;
reg        beep_on;

assign beep_gate = enable && moving && beep_on;

always @(posedge clk or negedge reset) begin
    if (!reset) begin
        tone_cnt   <= 25'd0;
        pulse_cnt  <= 25'd0;
        beep_on    <= 1'b0;
        buzzer_out <= 1'b0;
    end else if (!enable || !moving) begin
        tone_cnt   <= 25'd0;
        pulse_cnt  <= 25'd0;
        beep_on    <= 1'b0;
        buzzer_out <= 1'b0;
    end else begin
        if (pulse_cnt >= pulsecycle - 1) begin
            pulse_cnt <= 25'd0;
            beep_on   <= !beep_on;
        end else begin
            pulse_cnt <= pulse_cnt + 25'd1;
        end

        if (!beep_on) begin
            tone_cnt   <= 25'd0;
            buzzer_out <= 1'b0;
        end else if (tone_cnt >= togglecycle - 1) begin
            tone_cnt   <= 25'd0;
            buzzer_out <= !buzzer_out;
        end else begin
            tone_cnt   <= tone_cnt + 25'd1;
        end
    end
end
endmodule