module traffic_light(
    input clk,
    input rst,
    output reg red,
    output reg yellow,
    output reg green
);

reg [1:0] state;

always @(posedge clk or posedge rst) begin
    if (rst)
        state <= 2'b00;
    else
        state <= state + 1;
end

always @(*) begin
    case(state)
        2'b00: begin green = 1; yellow = 0; red = 0; end
        2'b01: begin green = 0; yellow = 1; red = 0; end
        2'b10: begin green = 0; yellow = 0; red = 1; end
        default: begin green = 1; yellow = 0; red = 0; end
    endcase
end

endmodule
