module branch_unit (
    input logic [31:0] rs1,
    input logic [31:0] rs2,
    input logic [2:0] funct3,  //branch op selector
    input logic branch,  //branch enable
    output logic take_branch  //branch decision
);
  always_comb begin
    take_branch = 0;
    if (branch == 1) begin
      case (funct3)
        3'b000:  take_branch = (rs1 == rs2);  //BEQ
        3'b001:  take_branch = (rs1 != rs2);
        3'b100:  take_branch = ($signed(rs1) < $signed(rs2));
        3'b101:  take_branch = ($signed(rs1) >= $signed(rs2));
        3'b110:  take_branch = (rs1 < rs2);
        3'b111:  take_branch = (rs1 >= rs2);
        default: take_branch = 0;
      endcase
    end
  end

endmodule : branch_unit
