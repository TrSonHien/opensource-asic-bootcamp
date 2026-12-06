`timescale 1ns/1ps
// Check the first count after releasing reset.
module counter_tb;
    reg clk = 1'b0, reset = 1'b1;
    wire [3:0] count;
    counter dut(clk, reset, count);
    always #5 clk = ~clk;
    initial begin
        #10 reset = 1'b0;
        #6;
        if (count !== 4'd1) $fatal(1, "Counter did not reach one");
        $finish;
    end
endmodule
