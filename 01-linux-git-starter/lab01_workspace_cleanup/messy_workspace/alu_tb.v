`timescale 1ns/1ps
// Try the same two inputs in both modes.
module alu_tb;
    reg select_and = 1'b0;
    wire [3:0] result;
    alu dut(4'd3, 4'd5, select_and, result);
    initial begin
        #1;
        if (result !== 4'd8) $fatal(1, "Addition gave the wrong result");
        select_and = 1'b1;
        #1;
        if (result !== 4'd1) $fatal(1, "AND gave the wrong result");
        $finish;
    end
endmodule
