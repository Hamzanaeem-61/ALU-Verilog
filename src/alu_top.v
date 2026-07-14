module alu_top (
    input clk,
    input rst,
    input [1:0] opcode,
    input [4:0] A_raw,
    input [4:0] B_raw,
    output [9:0] ALU_out_reg
);

    // =========================
    // Registered Inputs
    // =========================
    wire [4:0] A, B;

    d_register #(.WIDTH(5)) regA (clk, rst, A_raw, A);
    d_register #(.WIDTH(5)) regB (clk, rst, B_raw, B);

    // =========================
    // Functional Units
    // =========================
    wire [4:0] add_res, sub_res;
    wire add_carry, sub_carry;
    wire [9:0] mult_res;

    adder add_unit (.A(A), .B(B), .sum(add_res), .carry_out(add_carry));
    subtractor sub_unit (.A(A), .B(B), .diff(sub_res), .carry_out(sub_carry));
    shift_add_multiplier mult_unit (.A(A), .B(B), .product(mult_res));

    // =========================
    // FSM
    // =========================
    localparam IDLE = 2'b00,
               ADD  = 2'b01,
               SUB  = 2'b10,
               MUL  = 2'b11;

    reg [1:0] state, next_state;

    always @(posedge clk or posedge rst) begin
        if (rst)
            state <= IDLE;
        else
            state <= next_state;
    end

    always @(*) begin
        case (state)
            IDLE: begin
                case (opcode)
                    2'b00: next_state = ADD;
                    2'b01: next_state = SUB;
                    2'b10: next_state = MUL;
                    default: next_state = IDLE;
                endcase
            end
            ADD: next_state = IDLE;
            SUB: next_state = IDLE;
            MUL: next_state = IDLE;
            default: next_state = IDLE;
        endcase
    end

    // =========================
    // Combinational ALU Output
    // =========================
    wire [9:0] ALU_out;

    assign ALU_out =
        (state == ADD) ? {4'b0, add_carry, add_res} :
        (state == SUB) ? {{5{sub_res[4]}}, sub_res} :
        (state == MUL) ? mult_res :
                         10'b0;

    // =========================
    // Output Register (REUSED)
    // =========================
    d_register #(.WIDTH(10)) regOUT (
        .clk(clk),
        .rst(rst),
        .data_in(ALU_out),
        .data_out(ALU_out_reg)
    );

endmodule