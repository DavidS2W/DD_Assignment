module emergency_control (
input wire emer_active,   // 1 = on, 0 =off
output wire gate_open,   // 1 = both gates open
output wire buzzer_alarm,   // 1 = continuous beeping
output wire yellow_led   // 1 = yellow led on (for emergency only)
);
assign force_gates_open = emer_active;
assign buzzer_alarm     = emer_active;
assign yellow_led       = emer_active;
endmodule