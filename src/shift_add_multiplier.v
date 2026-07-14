module shift_add_multiplier (
    input [4:0] A,
    input [4:0] B,
    output [9:0] product
);
    // Structural implementation using partial products and shifting
    wire [9:0] p0 = B[0] ? {5'b0, A} : 10'b0;
    wire [9:0] p1 = B[1] ? {4'b0, A, 1'b0} : 10'b0;
    wire [9:0] p2 = B[2] ? {3'b0, A, 2'b0} : 10'b0;
    wire [9:0] p3 = B[3] ? {2'b0, A, 3'b0} : 10'b0;
    wire [9:0] p4 = B[4] ? {1'b0, A, 4'b0} : 10'b0;

    assign product = p0 + p1 + p2 + p3 + p4;
endmodule