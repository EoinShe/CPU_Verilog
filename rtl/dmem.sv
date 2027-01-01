module dmem (
    input  logic clk,
    input  logic mem_re, //from decoder
    input logic mem_we, //from decoder
    input logic [31:0] addr, //result of ALU
    input logic [31:0] wd, //from regfile to rs2
    output logic [31:0] rd //write badk
);

logic [31:0] mem[0:255];
 
 always_ff @(posedge clk) begin
     if (mem_we) begin
         mem[addr[9:2]] <= wd;
     end 
 end
 always_comb begin
     if(mem_re == 1)
     begin
         rd = mem[addr[9:2]];
     end
 else begin
     rd = 32'b0;
 end
 end
 
 
    
endmodule : dmem