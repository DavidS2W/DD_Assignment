module display_hex (
    input  wire [1:0]  mode,     
    input  wire [15:0] val,      
    output reg  [6:0]  HEX0,
    output reg  [6:0]  HEX1,
    output reg  [6:0]  HEX2,
    output reg  [6:0]  HEX3,
    output reg  [6:0]  HEX4,
    output reg  [6:0]  HEX5
);

    reg [6:0] ones_seg;
    reg [6:0] tens_seg;

    
    always @(*) begin
        case (val[3:0])
            4'd0: ones_seg = 7'b100_0000;
            4'd1: ones_seg = 7'b111_1001;
            4'd2: ones_seg = 7'b010_0100;
            4'd3: ones_seg = 7'b011_0000;
            4'd4: ones_seg = 7'b001_1001;
            4'd5: ones_seg = 7'b001_0010;
            4'd6: ones_seg = 7'b000_0010;
            4'd7: ones_seg = 7'b111_1000;
            4'd8: ones_seg = 7'b000_0000;
            4'd9: ones_seg = 7'b001_0000;
            default: ones_seg = 7'b011_1111; 
        endcase
    end

      always @(*) begin
        case (val[7:4])
            4'd0: tens_seg = 7'b100_0000;
            4'd1: tens_seg = 7'b111_1001;
            4'd2: tens_seg = 7'b010_0100;
            4'd3: tens_seg = 7'b011_0000;
            4'd4: tens_seg = 7'b001_1001;
            4'd5: tens_seg = 7'b001_0010;
            4'd6: tens_seg = 7'b000_0010;
            4'd7: tens_seg = 7'b111_1000;
            4'd8: tens_seg = 7'b000_0000;
            4'd9: tens_seg = 7'b001_0000;
            default: tens_seg = 7'b011_1111;
        endcase
    end

    
    always @(*) begin
       
        HEX0 = 7'b111_1111;
        HEX1 = 7'b111_1111;
        HEX2 = 7'b111_1111;
        HEX3 = 7'b111_1111;
        HEX4 = 7'b111_1111;
        HEX5 = 7'b111_1111;

        case (mode)
            2'd1: begin 
                HEX5 = 7'b000_1110; 
                HEX4 = 7'b000_0110; 
                HEX3 = 7'b000_0110; 
                HEX2 = 7'b111_1111; 
                HEX1 = tens_seg;
                HEX0 = ones_seg;
            end
            2'd2: begin 
                HEX1 = tens_seg;
                HEX0 = ones_seg;
            end
            2'd3: begin
                HEX3 = 7'b000_1110; 
                HEX2 = 7'b100_0001; 
                HEX1 = 7'b100_0111; 
                HEX0 = 7'b100_0111; 
            end
            default: begin
                HEX0 = 7'b011_1111; 
            end
        endcase
    end

endmodule
