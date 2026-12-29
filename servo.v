module servo #(
    parameter integer periodcycle = 1000000, // 20 ms at 50 MHz
    parameter integer closecycle = 50000,    // 1.0 ms (closed)
    parameter integer opencycle = 100000    // 2.0 ms (open)
)(
    input  wire clk,          
    input  wire reset,        // activelow reset (0= reset, 1= run)
    input  wire gate_open,    // 1 = open, 0 = closed
    input  wire enable,       
    output reg  servo_pwm,    
    output wire moving,       // 1 when moving
    output wire is_open       // 1 when open
);

    reg [19:0] period_cnt;    
    reg [19:0] target_pulse;  
    reg [19:0] current_pulse; 

    always @(posedge clk or negedge reset) begin
        if (!reset) begin
            period_cnt    <= 20'd0;
            target_pulse  <= closecycle[19:0];
            current_pulse <= closecycle[19:0];
            servo_pwm     <= 1'b0;
        end else begin
            
            target_pulse <= gate_open ? opencycle[19:0] : closecycle[19:0];

            if (period_cnt >= periodcycle - 1)
                period_cnt <= 20'd0;
            else
                period_cnt <= period_cnt + 20'd1;

            current_pulse <= target_pulse;

            if (!enable)
                servo_pwm <= 1'b0;
            else
                servo_pwm <= (period_cnt < current_pulse) ? 1'b1 : 1'b0;
        end
    end

    assign moving  = (current_pulse != target_pulse);
    assign is_open = gate_open && !moving;

endmodule