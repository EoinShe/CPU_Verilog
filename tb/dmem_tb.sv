module dmem_TB ();
  logic clk;
  logic mem_re;  //from decoder
  logic mem_we;  //from decoder
  logic [31:0] addr;  //result of ALU
  logic [31:0] wd;  //from regfile to rs2
  logic [31:0] rd;  //write badk
  int tests;
  int errors;


  dmem u_dmem (
      .clk   (clk),
      .mem_re(mem_re),
      .mem_we(mem_we),
      .addr  (addr),
      .wd    (wd),
      .rd    (rd)
  );


  task automatic check(input logic test_mem_re, input logic test_mem_we,
                       input logic [31:0] test_addr, input logic [31:0] test_wd,
                       input logic [31:0] expected_rd);

    mem_re = test_mem_re;
    mem_we = test_mem_we;
    addr = test_addr;
    wd = test_wd;
    if (test_mem_we) begin
      @(posedge clk);
    end


    #1;
    tests++;

    if (rd != expected_rd) begin
      $error("FAIL: %h does not match test %h", rd, expected_rd);
      errors++;
    end
    if (rd == expected_rd) begin
      $display("Success: %h matches %h", rd, expected_rd);
    end else begin
      $display("Successfully passed all tests");
    end

  endtask

  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end


  initial begin
    tests  = 0;
    errors = 0;
    // write deadbeef to addr 0
    check(0, 1, 32'd0, 32'hDEADBEEF, 32'd0);

    // read addr 0
    check(1, 0, 32'd0, 32'd0, 32'hDEADBEEF);

    // write 12345678 to addr 4
    check(0, 1, 32'd4, 32'h12345678, 32'd0);

    // read address 4
    check(1, 0, 32'd4, 32'd0, 32'h12345678);

    // check address 0 still contains DEADBEEF
    check(1, 0, 32'd0, 32'd0, 32'hDEADBEEF);

    // attempt to overwrite address 0 
    check(0, 0, 32'd0, 32'hCAFEBABE, 32'd0);

    // check address 0 was not overwritten
    check(1, 0, 32'd0, 32'd0, 32'hDEADBEEF);

    // disable reading and check rd = 0
    check(0, 0, 32'd0, 32'd0, 32'd0);
  end



endmodule : dmem_TB
