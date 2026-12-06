// Choose addition or bitwise AND for two four-bit inputs.
module alu(input [3:0] a, b, input select_and, output [3:0] result);
    assign result = select_and ? (a & b) : (a + b);
endmodule
