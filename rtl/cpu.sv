module cpu (
    input logic clk,
    input logic rst
);

  logic [31:0] pc_addr, pc_plus4, instr, imm;
  logic [31:0] rd1, rd2, alu_a, alu_b, alu_result;
  logic [31:0] mem_rdata, wb_data;
  logic [3:0] alu_op;
  logic [1:0] wb_sel;
  logic alu_a_sel, alu_b_sel, reg_we, mem_re, mem_we;
  logic branch, jal, jalr, take_branch;

  // Fetch
  pc u_pc (
      .clk         (clk),
      .rst         (rst),
      .branch      (branch),
      .branch_taken(take_branch),
      .jal         (jal),
      .jalr        (jalr),
      .imm         (imm),
      .rs1_data    (rd1),
      .pc          (pc_addr),
      .pc_plus4    (pc_plus4)
  );

  imem u_imem (
      .addr (pc_addr),
      .instr(instr)
  );

  // Decode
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

  imm_gen u_imm_gen (
      .instr(instr),
      .imm  (imm)
  );

  regfile u_regfile (
      .clk(clk),
      .we (reg_we),
      .rs1(instr[19:15]),
      .rs2(instr[24:20]),
      .rd (instr[11:7]),
      .wd (wb_data),
      .rd1(rd1),
      .rd2(rd2)
  );

  // Execute
  assign alu_a = alu_a_sel ? pc_addr : rd1;
  assign alu_b = alu_b_sel ? imm : rd2;

  alu u_alu (
      .OP(alu_op),
      .A (alu_a),
      .B (alu_b),
      .Y (alu_result)
  );

  // Cbranch_unit
  branch_unit u_branch_unit (
      .branch(branch),
      .rs1         (rd1),
      .rs2         (rd2),
      .funct3      (instr[14:12]),
      .take_branch(take_branch)

  );

  // Memory
  dmem u_dmem (
      .clk   (clk),
      .mem_re(mem_re),
      .mem_we(mem_we),
      .addr  (alu_result),
      .wd    (rd2),
      .rd    (mem_rdata)
  );

  // Write-back
  always_comb begin
    case (wb_sel)
      2'd0: wb_data = alu_result;
      2'd1: wb_data = mem_rdata;
      2'd2: wb_data = pc_plus4;
      2'd3: wb_data = imm;
      default: wb_data = alu_result;
    endcase
  end

endmodule : cpu