module adder (
    input [4:0] A,
    input [4:0] B,
    output [4:0] sum,
    output carry_out
);
    assign {carry_out, sum} = A + B;
endmodule
