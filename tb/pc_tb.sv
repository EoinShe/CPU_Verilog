module pc_tb ();
  logic clk;
  logic rst;
  logic branch;
  logic branch_taken;
  logic jal;  //jump+link
  logic jalr;  //reg jump
  logic [31:0] imm;  //offset
  logic [31:0] rs1_data;  //base addr for jalr
  logic [31:0] pc;  //current addr
  logic [31:0] pc_plus4;  //return addr for jump
  int tests;
  int errors;

  pc u_pc (
      .clk         (clk),
      .rst         (rst),
      .branch      (branch),
      .branch_taken(branch_taken),
      .jal         (jal),
      .jalr        (jalr),
      .imm         (imm),
      .rs1_data    (rs1_data),
      .pc          (pc),
      .pc_plus4    (pc_plus4)
  );

  task automatic check(input logic test_rst, input logic test_branch, input logic test_branch_taken,
                       input logic test_jal, input logic test_jalr, input logic [31:0] test_imm,
                       input logic [31:0] test_rs1_data, input logic [31:0] expected_pc);
    rst = test_rst;
    branch = test_branch;
    branch_taken = test_branch_taken;
    jal = test_jal;
    jalr = test_jalr;
    imm = test_imm;
    rs1_data = test_rs1_data;
    @(posedge clk);
    #1;


    tests++;

    if (pc != expected_pc) begin
      errors++;
      $error("FAIL: Expected PC = %h, Actual PC = %h", expected_pc, pc);
    end else begin
      $display("PASS: PC = %h", pc);
    end
  endtask

  initial begin
    clk = 0;
    forever begin
      #5 clk = ~clk;
    end

  end

  initial begin
    tests  = 0;
    errors = 0;

    // rwest
    check(1, 0, 0, 0, 0, 0, 0, 0);
    // pc++
    check(0, 0, 0, 0, 0, 0, 0, 4);
    check(0, 0, 0, 0, 0, 0, 0, 8);
    check(0, 0, 0, 0, 0, 0, 0, 12);

    // jal
    check(0, 0, 0, 1, 0, 20, 0, 32);
    check(0, 0, 0, 1, 0, 100, 0, 132);
    check(0, 0, 0, 1, 0, -20, 0, 112);
    check(0, 0, 0, 1, 0, 0, 0, 112);

    // jalr
    check(0, 0, 0, 0, 1, 20, 100, 120);
    check(0, 0, 0, 0, 1, -20, 100, 80);
    check(0, 0, 0, 0, 1, 3, 100, 102);
    check(0, 0, 0, 0, 1, 0, 101, 100);

    // branch taken
    check(0, 1, 1, 0, 0, 16, 0, 116);
    check(0, 1, 1, 0, 0, 20, 0, 136);
    check(0, 1, 1, 0, 0, -20, 0, 116);

    // branch !taken
    check(0, 1, 0, 0, 0, 20, 0, 120);
    check(0, 1, 0, 0, 0, 100, 0, 124);

    // testing priority

    // jarl > jal
    check(0, 0, 0, 1, 1, 20, 200, 220);
    // jal; > branch 
    check(0, 1, 1, 1, 0, 20, 0, 240);
    // jalr >  everything else
    check(0, 1, 1, 1, 1, 20, 300, 320);
    // rst takes prior
    check(1, 1, 1, 1, 1, 20, 300, 0);

  end
endmodule : pc_tb

