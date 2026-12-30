class alu_transaction;
  constraint limit {
    // a inside {[0:10]};
    b inside {[0 : 32]};
  }
  rand logic [31:0] a, b;
endclass


module ALU_tb ();
  logic [3:0] op;
  logic [31:0] a, b;
  logic [31:0] y;
  alu DUT (
      .A (a),
      .B (b),
      .Y (y),
      .OP(op)
  );

  alu_transaction randints;

  initial begin
    randints = new();

    for (int i = 0; i <= 9; i++) begin
      randints.randomize();
      a  = randints.a;
      b  = randints.b;
      op = i;
      #15;
      $display("A=%d B=%d Y=%d, RandintsA=%d, RandintsB = %d", a, b, y, a, b);
    end
    $finish;
  end
endmodule : ALU_tb
