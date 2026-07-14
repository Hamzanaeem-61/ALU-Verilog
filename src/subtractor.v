module subtractor (
    input [4:0] A,
    input [4:0] B,
    output [4:0] diff,
    output carry_out
);
    wire [4:0] b_comp;
    assign b_comp = ~B + 1'b1;
    assign {carry_out, diff} = A + b_comp;
endmodule