module branch_unit_tb;
  logic [31:0] rs1;
  logic [31:0] rs2;
  logic [2:0] funct3;  //branch op selector
  logic branch;  //branch enable
  logic take_branch;  //branch decision
  int tests;
  int errors;
  branch_unit u_branch_unit (
      .rs1        (rs1),
      .rs2        (rs2),
      .funct3     (funct3),
      .branch     (branch),
      .take_branch(take_branch)
  );

  task automatic check(input logic [31:0] test_rs1, input logic [31:0] test_rs2,
                       input logic [2:0] test_funct3, input logic test_branch,
                       logic expected_take_branch);

    rs1 = test_rs1;
    rs2 = test_rs2;
    funct3 = test_funct3;
    branch = test_branch;
    #1;

    tests++;

    if ({take_branch} !== {expected_take_branch}) begin

      errors++;
      $error("FAIL: instr = %d, %d, %b", rs1, rs2, funct3);

    end else begin
      $display("PASS: instr = %d, %d, %b", rs1, rs2, funct3);
    end
  endtask

  initial begin
    tests  = 0;
    errors = 0;


    //branch equal
    check(100, 100, 3'b000, 1, 1);
    check(-15, -15, 3'b000, 1, 1);
    check(20, 9, 3'b000, 1, 0);
    check(-20, -9, 3'b000, 1, 0);

    //Branch not equal
    check(20, 5, 3'b001, 1, 1);
    check(-20, -5, 3'b001, 1, 1);
    check(20, 20, 3'b001, 1, 0);
    check(-20, -20, 3'b001, 1, 0);


    //branch less than (signed)
    check(10, 5, 3'b100, 1, 0);
    check(5, 10, 3'b100, 1, 1);
    check(32'hFFFFFFFF, 1, 3'b100, 1, 1);


    //branch if greater than/equal trior
    check(10, 5, 3'b101, 1, 1);
    check(5, 10, 3'b101, 1, 0);
    check(10, 10, 3'b101, 1, 1);


    //Branch if lessthan (unsigned)
    check(5, 10, 3'b110, 1, 1);
    check(32'hFFFFFFFF, 1, 3'b110, 1, 0);


    //branch if GRE (unsigned)
    check(10, 5, 3'b111, 1, 1);
    check(32'hFFFFFFFF, 1, 3'b111, 1, 1);


    // Branch disabled
    check(10, 10, 3'b000, 0, 0);

    // Invalid funct3
    check(10, 10, 3'b010, 1, 0);
    check(10, 10, 3'b011, 1, 0);



  end

endmodule : branch_unit_tb
