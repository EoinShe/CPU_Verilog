module regfile(
    input logic clk, //clock
    input logic we, //write enable,
    input logic [4:0] rd, //which reg to write 
    input logic [31:0] wd, //data to write
    input logic [4:0] rs1, rs2, //which reg to read
    output logic [31:0] rd1, rd2 //DAta read out 
);
    logic [31:0] memory[0:31];
    always_ff@(posedge clk)
    begin
          if (we == 1 && rd != 0) begin
              memory[rd] <= wd; 
          end      
    end
    always_comb begin
        if(rs1 == 0) begin
            rd1 = 0;
        end
    else begin
        rd1 = memory[rs1];
    end
    if(rs2 == 0) begin
        rd2 = 0;
    end
    else begin
        rd2 = memory[rs2];
    end
    // else
    // begin
        
    //     rd2 = memory[rs2];
    // end
        
    end
endmodule