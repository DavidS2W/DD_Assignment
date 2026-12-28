module ir_detect (
    input  wire clk,       
    input  wire rst_n,     
    input  wire ir_raw,   
    output reg  detected   );

    reg [19:0] count;
    wire car_seen = ~ir_raw; 

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            count    <= 0;
            detected <= 0;
        end else if (car_seen == detected) begin
            count <= 0;
        end else begin
            count <= count + 1;
            if (count == 20'd500000) begin 
                detected <= car_seen;
                count    <= 0;
            end
        end
    end

endmodule
