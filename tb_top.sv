`timescale 1ns / 1ps

// Checks top, and says how it went: Run it (F5) from its tab, or from
// Simulation in the sidebar.
module tb_top;
    logic       clk = 0;
    logic       rst = 1;
    logic       en  = 0;
    logic [7:0] count;
    logic       wrap;
    int         failed = 0;

    top #(.WIDTH(8)) dut (.clk(clk), .rst(rst), .en(en), .count(count), .wrap(wrap));

    always #5 clk = ~clk;

    task automatic check(input string what, input logic ok);
        if (ok) $display("PASS: %s", what);
        else begin
            $display("FAIL: %s (count is %0d)", what, count);
            failed++;
        end
    endtask

    initial begin
        repeat (2) @(posedge clk);
        rst <= 0;
        en  <= 1;
        repeat (10) @(posedge clk);
        #1 check("counts while enabled", count == 8'd10);
        en <= 0;
        repeat (3) @(posedge clk);
        #1 check("holds while disabled", count == 8'd10);
        en <= 1;
        repeat (245) @(posedge clk);
        #1 check("says it is about to wrap", wrap);
        @(posedge clk);
        #1 check("wraps to zero", count == 0);
        if (failed == 0) $display("ALL TESTS PASSED");
        else $display("%0d TESTS FAILED", failed);
        $finish;
    end
endmodule
