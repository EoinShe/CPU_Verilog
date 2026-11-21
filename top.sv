`timescale 1ns / 1ps

// A counter to start from: counts up while `en` is high, and says when it
// is about to wrap. Its diagram opens from the chip on its row in Files.
module top #(
    parameter int WIDTH = 8
) (
    input  logic             clk,
    input  logic             rst,
    input  logic             en,
    output logic [WIDTH-1:0] count,
    output logic             wrap
);
    always_ff @(posedge clk) begin
        if (rst)
            count <= '0;
        else if (en)
            count <= count + 1'b1;
    end

    assign wrap = en && count == '1;
endmodule
