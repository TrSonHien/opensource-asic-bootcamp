`timescale 1ns/1ps
// Check that changing the select bit changes the output.
module mux2_tb;
    reg select_b = 1'b0;
    wire result;
    mux2 dut(1'b0, 1'b1, select_b, result);
    initial begin
        #1;
        if (result !== 1'b0) $fatal(1, "Input A was not selected");
        select_b = 1'b1;
        #1;
        if (result !== 1'b1) $fatal(1, "Input B was not selected");
        $finish;
    end
endmodule
