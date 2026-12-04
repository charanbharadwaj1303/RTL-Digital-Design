// Synthetic verification of the reconstructed counter only.
`timescale 1ns/1ps
module counter_tb;
    reg clk = 0;
    reg reset = 1;
    reg enable = 1;
    wire [7:0] count;
    integer i;
    counter dut(clk, reset, enable, count);
    always #5 clk = ~clk;
    task tick;
        begin @(posedge clk); #1; end
    endtask
    initial begin
        tick;
        if (count !== 8'd0) $fatal(1, "Reset priority failed");
        @(negedge clk); reset = 0;
        for (i=1; i<=255; i=i+1) begin
            tick;
            if (count !== i[7:0]) $fatal(1, "Count mismatch");
        end
        tick;
        if (count !== 8'd0) $fatal(1, "Overflow failed");
        @(negedge clk); enable = 0;
        repeat (3) tick;
        if (count !== 8'd0) $fatal(1, "Hold failed");
        @(negedge clk); enable = 1;
        tick;
        @(negedge clk); reset = 1; enable = 0;
        tick;
        if (count !== 8'd0) $fatal(1, "Reset with disabled enable failed");
        $display("PASS: reconstructed counter checks");
        $finish;
    end
    initial begin #5000; $fatal(1, "Timeout"); end
endmodule
