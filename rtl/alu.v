module alu (
    input  logic [ 3:0] OP,
    input  logic [31:0] A,
    B,
    output logic [31:0] Y
);
  always_comb begin
    case (OP)
      4'd0: Y = A + B;
      4'd1: Y = A - B;
      4'd2: Y = A & B;
      4'd3: Y = A | B;
      4'd4: Y = A ^ B;
      4'd5: Y = A >> B[4:0];
      4'd6: Y = A << B[4:0];
      4'd7: Y = $signed(A) >>> B[4:0];
      4'd8: if ($signed(A) < $signed(B)) Y = 32'd1;
 else Y = 32'd0;
      4'd9: if (A < B) Y = 32'd1;
 else Y = 32'd0;

      default: Y = 0;


    endcase
  end


endmodule : alu
