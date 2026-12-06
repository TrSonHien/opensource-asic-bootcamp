// Choose between the counter output and the ALU output.
module chip_top(input clk, reset, show_count, input [3:0] a, b,
                output [3:0] result);
    wire [3:0] sum, count;
    alu add(a, b, 1'b0, sum);
    counter timer(clk, reset, count);
    assign result = show_count ? count : sum;
endmodule
