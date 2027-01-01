module imem (
    input  logic [31:0] addr,
    output  logic [31:0] instr
    );

logic[31:0] mem[0:255];

initial begin
    $readmemh("/home/eoin/Projects/Verilog/CPU/programs/test_add.hex", mem);
end

always_comb begin
    instr = mem[addr[9:2]];
end
    
endmodule : imem