module decoder_tb;
    logic [31:0] instr;  //instructyion
    logic [3:0] alu_op;  //alu encoding
    logic alu_a_sel;  // 0=rs1; 1=Program counter (PC)
    logic alu_b_sel;  // 0=rs2; 1=imm
    logic reg_we;  //write to reg regfile
    logic mem_re;  //laod
    logic mem_we;  //store
    logic branch;  //cond branch
    logic jal, jalr;  //jumps
    logic [1:0] wb_sel;  //0 = ALU, 1 = load data, 2 = PC + 4, 3 = imm

  int tests = 0;
  int errors = 0;
  decoder u_decoder (
      .instr    (instr),
      .alu_op   (alu_op),
      .alu_a_sel(alu_a_sel),
      .alu_b_sel(alu_b_sel),
      .reg_we   (reg_we),
      .mem_re   (mem_re),
      .mem_we   (mem_we),
      .branch   (branch),
      .jal      (jal),
      .jalr     (jalr),
      .wb_sel   (wb_sel)
  );


  task automatic check(input logic [31:0] test_instr, input logic [3:0] exp_alu_op,
                       input logic exp_alu_a_sel, input logic exp_alu_b_sel, input logic exp_reg_we,
                       input logic exp_mem_re, input logic exp_mem_we, input logic exp_branch,
                       input logic exp_jal, input logic exp_jalr, input logic [1:0] exp_wb_sel);

    instr = test_instr;
    #1;

    tests++;

    if ({alu_op, alu_a_sel, alu_b_sel, reg_we,
             mem_re, mem_we, branch, jal, jalr, wb_sel}
            !==
            {exp_alu_op, exp_alu_a_sel, exp_alu_b_sel,
             exp_reg_we, exp_mem_re, exp_mem_we,
             exp_branch, exp_jal, exp_jalr, exp_wb_sel}) begin

      errors++;
      $error("FAIL: instr = %h", test_instr);

    end else begin
      $display("PASS: instr = %h", test_instr);
    end
  endtask


  initial begin

    // +
    check(32'h00000033, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0);

    // -
    check(32'h40000033, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0);

    // laod
    check(32'h00002083, 0, 0, 1, 1, 1, 0, 0, 0, 0, 1);

    // store
    check(32'h00202023, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0);

    // branch
    check(32'h00000063, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0);

    // lui
    check(32'h00000037, 0, 0, 0, 1, 0, 0, 0, 0, 0, 3);

    // auipc
    check(32'h00000017, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0);

    // jal
    check(32'h0000006F, 0, 0, 0, 1, 0, 0, 0, 1, 0, 2);

    // jarl
    check(32'h00000067, 0, 0, 1, 1, 0, 0, 0, 0, 1, 2);


    // r type

    for (int i = 0; i < 8; i++) begin
      for (int j = 0; j < 2; j++) begin

        case (i)
          0:
          check({((j == 1) ? 7'b0100000 : 7'b0000000), 5'd2, 5'd1, i[2:0], 5'd3, 7'b0110011}, (j == 1) ? 1 : 0, 0,
                0, 1, 0, 0, 0, 0, 0, 0);
          1:
          check({7'b0000000, 5'd2, 5'd1, i[2:0], 5'd3, 7'b0110011}, 5, 0, 0, 1, 0, 0, 0, 0, 0, 0);
          2:
          check({7'b0000000, 5'd2, 5'd1, i[2:0], 5'd3, 7'b0110011}, 8, 0, 0, 1, 0, 0, 0, 0, 0, 0);
          3:
          check({7'b0000000, 5'd2, 5'd1, i[2:0], 5'd3, 7'b0110011}, 9, 0, 0, 1, 0, 0, 0, 0, 0, 0);
          4:
          check({7'b0000000, 5'd2, 5'd1, i[2:0], 5'd3, 7'b0110011}, 4, 0, 0, 1, 0, 0, 0, 0, 0, 0);
          5:
          check({((j == 1) ? 7'b0100000 : 7'b0000000), 5'd2, 5'd1, i[2:0], 5'd3, 7'b0110011}, (j == 1) ? 7 : 6, 0,
                0, 1, 0, 0, 0, 0, 0, 0);
          6:
          check({7'b0000000, 5'd2, 5'd1, i[2:0], 5'd3, 7'b0110011}, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0);
          7:
          check({7'b0000000, 5'd2, 5'd1, i[2:0], 5'd3, 7'b0110011}, 2, 0, 0, 1, 0, 0, 0, 0, 0, 0);
        endcase

      end
    end


    // i type

    for (int i = 0; i < 8; i++) begin
      for (int j = 0; j < 2; j++) begin

        case (i)
          0:
          check({((j == 1) ? 7'b0100000 : 7'b0000000), 5'd2, 5'd1, i[2:0], 5'd3, 7'b0010011}, 0, 0, 1, 1,
                0, 0, 0, 0, 0, 0);
          1:
          check({7'b0000000, 5'd2, 5'd1, i[2:0], 5'd3, 7'b0010011}, 5, 0, 1, 1, 0, 0, 0, 0, 0, 0);
          2:
          check({7'b0000000, 5'd2, 5'd1, i[2:0], 5'd3, 7'b0010011}, 8, 0, 1, 1, 0, 0, 0, 0, 0, 0);
          3:
          check({7'b0000000, 5'd2, 5'd1, i[2:0], 5'd3, 7'b0010011}, 9, 0, 1, 1, 0, 0, 0, 0, 0, 0);
          4:
          check({7'b0000000, 5'd2, 5'd1, i[2:0], 5'd3, 7'b0010011}, 4, 0, 1, 1, 0, 0, 0, 0, 0, 0);
          5:
          check({((j == 1) ? 7'b0100000 : 7'b0000000), 5'd2, 5'd1, i[2:0], 5'd3, 7'b0010011}, (j == 1) ? 7 : 6, 0,
                1, 1, 0, 0, 0, 0, 0, 0);
          6:
          check({7'b0000000, 5'd2, 5'd1, i[2:0], 5'd3, 7'b0010011}, 3, 0, 1, 1, 0, 0, 0, 0, 0, 0);
          7:
          check({7'b0000000, 5'd2, 5'd1, i[2:0], 5'd3, 7'b0010011}, 2, 0, 1, 1, 0, 0, 0, 0, 0, 0);
        endcase

      end
    end

    
    // invalid opcoed
    check(32'hFFFFFFFF, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);


    $display("--------------------------------");
    $display("Tests: %0d", tests);
    $display("Errors: %0d", errors);

    if (errors == 0) $display("ALL TESTS PASSED");
    else $fatal(1, "TESTBENCH FAILED");

    $finish;
  end

endmodule
