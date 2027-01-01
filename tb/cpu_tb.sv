module cpu_tb;
  logic clk = 0;
  logic rst = 1;

  int tests = 0;
  int errors = 0;

  cpu dut (
      .clk(clk),
      .rst(rst)
  );

  always #5 clk = ~clk;

  task automatic check(input string name, input logic [31:0] actual,
                       input logic [31:0] expected);
    tests++;

    if (actual !== expected) begin
      errors++;
      $error("FAIL: %s = %h, expected %h", name, actual, expected);
    end else begin
      $display("PASS: %s = %h", name, actual);
    end
  endtask


  initial begin
    // hold reset for two cycles
    repeat (2) @(negedge clk);
    check("pc in reset", dut.pc_addr, 32'd0);
    rst = 0;

    // addi x1, x0, 5
    @(negedge clk);
    check("pc", dut.pc_addr, 32'd4);
    check("x1", dut.u_regfile.memory[1], 32'd5);

    // addi x2, x0, 7
    @(negedge clk);
    check("pc", dut.pc_addr, 32'd8);
    check("x2", dut.u_regfile.memory[2], 32'd7);

    // add x3, x1, x2
    @(negedge clk);
    check("pc", dut.pc_addr, 32'd12);
    check("x3", dut.u_regfile.memory[3], 32'd12);


    $display("--------------------------------");
    $display("Tests: %0d", tests);
    $display("Errors: %0d", errors);

    if (errors == 0) $display("ALL TESTS PASSED");
    else $fatal(1, "TESTBENCH FAILED");

    $finish;
  end

endmodule : cpu_tb