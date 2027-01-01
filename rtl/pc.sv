module pc (
    input logic clk,
    input logic rst,
    input logic branch,
    input logic branch_taken,
    input logic jal,  //jump+link
    input logic jalr,  //reg jump
    input logic [31:0] imm,  //offset
    input logic [31:0] rs1_data,  //base addr for jalr
    output logic [31:0] pc,  //current addr
    output logic [31:0] pc_plus4  //return addr for jump
);


  always_ff @(posedge clk) begin
    if (rst) begin
      pc <= 0;
    end else if (jalr == 1) begin
      pc <= (rs1_data + imm) & 32'hFFFFFFFE;  //mask to clear bit 0 because
      // standard 32-bit instructions are 4-byte aligned.
      // with the compressed extension, instructions can be 2-byte aligned. if we clear bit 0 we ensure the JALR target is at least 2-byte aligned.
    end else if (jal == 1) begin
      pc <= pc + imm;
    end else if (branch == 1 && branch_taken == 1) begin  //branch traken
      pc <= pc+imm;
    end
  else if (branch==1 && branch_taken ==0) begin //branch not taken
    pc <= pc_plus4;
  end
else
pc <= pc + 4;
  end
  always_comb begin
    pc_plus4 = pc +4;
  end
endmodule : pc
