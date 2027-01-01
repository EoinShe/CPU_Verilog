module imem_tb ();
    logic [31:0] addr;
    logic [31:0] instr;
int errors;
int tests;
imem u_imem (
    .addr  (addr),
    .instr (instr)
);


task automatic check(input logic [31:0] test_addr, input logic [31:0] test_instr);
    addr = test_addr;
    #1;
    tests++;
    
    if(test_instr != instr) begin
        $error("FAIL: %h does not match %h", instr, test_instr);
        errors++;
    end
    else if (errors == 0) begin
$display("All tests passde");    
end
else 
begin
    $display("SUCCESS: %h matches %h", instr, test_instr);
end

endtask


    initial begin
        errors = 0;
        tests = 0;
        check(32'd0, 31'h00500093);
        check(32'd4, 32'h00700113);
        check(32'd8, 32'h002081B3);
    end
endmodule : imem_tb