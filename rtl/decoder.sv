module decoder (
    input logic [31:0] instr,  //instructyion
    output logic [3:0] alu_op,  //alu encoding
    output logic alu_a_sel,  // 0=rs1, 1=Program counter (PC)
    output logic alu_b_sel,  // 0=rs2, 1=imm
    output logic reg_we,  //write to reg regfile
    output logic mem_re,  //laod
    output logic mem_we,  //store
    output logic branch,  //cond branch
    output logic jal,
    jalr,  //jumps
    output logic [1:0] wb_sel  //0 = ALU, 1 = load data, 2 = PC + 4, 3 = imm
);
  always_comb begin
    alu_op = 4'b0000;
    reg_we = 1'b0;
    alu_b_sel = 1'b0;
    alu_a_sel = 1'b0;
    mem_re = 1'b0;
    mem_we = 1'b0;
    branch = 1'b0;
    jal = 1'b0;
    jalr = 1'b0;
    wb_sel = 2'b00;

    case (instr[6:0])
      7'b0110011: begin  //register ALU
        reg_we = 1'b1;
        case (instr[14:12])
          3'b000:  alu_op = instr[30] ? 4'd1 : 4'd0;  // SUB : ADD
          3'b001:  alu_op = 4'd5;
          3'b010:  alu_op = 4'd8;
          3'b011:  alu_op = 4'd9;
          3'b100:  alu_op = 4'd4;
          3'b101:  alu_op = instr[30] ? 4'd7 : 4'd6;  // SRA : SRL
          3'b110:  alu_op = 4'd3;
          3'b111:  alu_op = 4'd2;
          default: alu_op = 4'd0;
        endcase
      end
      7'b0010011: begin  //immediate ALU
        reg_we = 1'b1;
        alu_b_sel = 1'b1;
        case (instr[14:12])
          3'b000:  alu_op = 4'd0;
          3'b001:  alu_op = 4'd5;
          3'b010:  alu_op = 4'd8;
          3'b011:  alu_op = 4'd9;
          3'b100:  alu_op = 4'd4;
          3'b101:  alu_op = instr[30] ? 4'd7 : 4'd6;  // SRAI : SRLI
          3'b110:  alu_op = 4'd3;
          3'b111:  alu_op = 4'd2;
          default: alu_op = 4'd0;
        endcase
      end
      7'b0000011: begin  //load
        reg_we = 1'b1;
        mem_re = 1'b1;
        alu_b_sel = 1'b1;
        wb_sel = 2'd1;
      end

      7'b0100011: begin  //store
        mem_we = 1'b1;
        alu_b_sel = 1'b1;
      end

      7'b1100011: begin  //branch
        branch = 1'b1;
      end

      7'b0110111: begin  //load upper immediate (LUI)
        reg_we = 1'b1;
        wb_sel = 2'd3;
      end

      7'b0010111: begin  //AUIPC
        reg_we = 1'b1;
        alu_a_sel = 1'b1;
        alu_b_sel = 1'b1;
      end


      7'b1101111: begin  //jal
        reg_we = 1'b1;
        jal = 1'b1;
        wb_sel = 2'd2;
      end

      7'b1100111: begin  //jalr
        reg_we = 1'b1;
        jalr = 1'b1;
        alu_b_sel = 1'b1;
        wb_sel = 2'd2;
      end
      default: ;


    endcase



  end

endmodule : decoder
