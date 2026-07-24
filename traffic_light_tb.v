`timescale 1ns/1ps

module traffic_light_tb;

reg clk, rst;
wire red, yellow, green;

traffic_light uut (
    .clk(clk),
    .rst(rst),
    .red(red),
    .yellow(yellow),
    .green(green)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    clk = 0;
    rst = 1;
    
    #10 rst = 0;

    #100 $finish;
end

initial begin
    $dumpfile("traffic.vcd");
    $dumpvars(0, traffic_light_tb);
end

endmodule
