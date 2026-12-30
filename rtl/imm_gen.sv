// I = Immediate
// S = Store
// B = Branch
// U = Upper Immediate
// J = jump
//only support 32 bits, potential for 16 bit tbd
module imm_gen (
    input logic [31:0] instr,  //input
    output logic [31:0] imm  //output
);

  logic [6:0] opcode;
  logic [31:0] imm_i, imm_s, imm_b, imm_u, imm_j;

  assign opcode = instr[6:0];
  assign imm_i  = {{20{instr[31]}}, instr[31:20]};
  assign imm_s  = {{20{instr[31]}}, instr[31:25], instr[11:7]};
  assign imm_b  = {{20{instr[31]}}, instr[7], instr[30:25], instr[11:8], 1'b0};
  assign imm_u  = {instr[31:12], {12{1'b0}}};
  assign imm_j  = {{12{instr[31]}}, instr[19:12], instr[20], instr[30:21], 1'b0};




  always_comb begin
    case (opcode)
      7'b0010011: imm = imm_i;
      7'b0000011: imm = imm_i;
      7'b1100111: imm = imm_i;
      7'b0100011: imm = imm_s;
      7'b1100011: imm = imm_b;
      7'b0110111: imm = imm_u;
      7'b0010111: imm = imm_u;
      7'b1101111: imm = imm_j;
      default: imm = 32'b0;
    endcase
  end

endmodule : imm_gen
