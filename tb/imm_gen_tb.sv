//EXTREMELY simple version of a scoreboard
module imm_gen_TB ();
  logic [31:0] instr;  //input
  logic [31:0] imm;  //output
  logic [ 6:0] opcode;
  logic [31:0] imm_i, imm_s, imm_b, imm_u, imm_j;
  logic [31:0] test_instr  [0:7];
  logic [31:0] actual_imm  [0:7];
  logic [31:0] expected_imm[0:7];

  imm_gen DUT (
      .instr(instr),
      .imm  (imm)
  );
  initial begin
    test_instr[0]   = 32'h0080A103;  //load opcode
    test_instr[1]   = 32'h004100E7;  //Jump And Link Register Opcode
    test_instr[2]   = 32'h80000097;  //Add Upper Immediate to PC, top bit set
    test_instr[3]   = 32'hFE20AE23;  //negative S-type
    test_instr[4]   = 32'h00000463;  //positive branc
    test_instr[5]   = 32'h000000E3;  //B type bit 11
    test_instr[6]   = 32'h0010006F;  // J type bit 11 
    test_instr[7]   = 32'h002081B3;  // default branch 



    expected_imm[0] = 32'h00000008;
    expected_imm[1] = 32'h00000004;
    expected_imm[2] = 32'h80000000;
    expected_imm[3] = 32'hFFFFFFFC;
    expected_imm[4] = 32'h00000008;
    expected_imm[5] = 32'h00000800;
    expected_imm[6] = 32'h00000800;
    expected_imm[7] = 32'h00000000;

    for (int i = 0; i <= 7; i++) begin
      instr = test_instr[i];
      #5;
      actual_imm[i] = imm;
      if (expected_imm[i] !== actual_imm[i]) begin
        $error("actuial Imm doesnt maytch expexcted imm");
      end else begin
        $display("Test %0d passed", i);
      end
    end
  end
endmodule : imm_gen_TB
