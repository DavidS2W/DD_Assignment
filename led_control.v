module led_control (
input  wire enable,     // 1 = normal, 0 = turn off for standby
input  wire gate_open,  // 1 = gate open, 0 = gate closed
output wire red_led,    
output wire green_led   
);

assign green_led = enable && gate_open;
assign red_led   = enable && !gate_open;
endmodule