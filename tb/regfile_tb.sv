
class regfile_transaction;
  constraint limit {
    we == 0;
  }
  rand logic we;
endclass

module regfile_tb ();
  logic clk;
  logic we;
  logic [4:0] rd;
  logic [31:0] wd;
  logic [4:0] rs1, rs2;
  logic [31:0] rd1, rd2;
  logic and_1;

  regfile DUT (
      .clk(clk),
      .we (we),
      .rd (rd),
      .wd (wd),
      .rs1(rs1),
      .rs2(rs2),
      .rd1(rd1),
      .rd2(rd2)
  );

  initial begin
    clk = 0;
    forever begin
      #5 clk = ~clk;
    end
  end

  regfile_transaction randomflip;

  initial begin
    randomflip = new();
    we = 1;

    fork
      begin
        for (int i = 1; i <= 4; i++) begin
          @(posedge clk);
          #5;
          rd  = i;
          rs1 = rd;

          for (int j = 0; j <= 10; j++) begin
            @(negedge clk);
            wd = j;
            #10;
            if (rd1 != wd) begin
              $error("rd1 does not equal wd");
            end
          end
        end
      end
    join

    if (!randomflip.randomize())
      $fatal("Randomisation failed");

    we = randomflip.we;

    for (int k = 4; k >= 1; k--) begin
      @(posedge clk);
      #5;
      rd  = k;
      rs2 = rd;

      for (int l = 10; l >= 0; l--) begin
        @(negedge clk);
        wd = l;
        #10;
        if (rd2 != wd) begin
$display("Time=%0t | we=%b | rd=%d | rs2=%d | wd=%d | rd2=%d",
         $time, we, rd, rs2, wd, rd2);        end
      end
    end
@(negedge clk);
we  = 1;
rd  = 0;
rs1 = 0;
rs2 = 0;
wd  = 32'hDEADBEEF;

@(posedge clk);
#1;
if (rd1 !== 32'd0 || rd2 !== 32'd0)
  $error("x0 failed: rd1=%h rd2=%h", rd1, rd2);
else
  $display("x0 test passed");
    $finish;
  end

endmodule : regfile_tb
