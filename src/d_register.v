module d_register #(parameter WIDTH = 5) (
    input clk,
    input rst,
    input [WIDTH-1:0] data_in,
    output reg [WIDTH-1:0] data_out
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            data_out <= 0;
        else
            data_out <= data_in;
    end
endmodule