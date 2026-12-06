// Select one of two input bits.
module mux2(input a, b, select_b, output result);
    assign result = select_b ? b : a;
endmodule
