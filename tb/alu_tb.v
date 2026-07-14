`timescale 1ns/1ps
module alu_tb;

    reg clk, rst;
    reg [1:0] opcode;
    reg [4:0] A_raw, B_raw;
    wire [9:0] ALU_out_reg;

    alu_top uut (clk, rst, opcode, A_raw, B_raw, ALU_out_reg);

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        // Initialize
        clk = 0; rst = 1; opcode = 0; A_raw = 0; B_raw = 0;
        #10 rst = 0;

        // =========================
        // ADDITION TESTS
        // =========================
        opcode = 2'b00;

        // Basic
        A_raw = 5'd5; B_raw = 5'd5; #20;   // 8

      
        // =========================
        // SUBTRACTION TESTS
        // =========================
        opcode = 2'b01;

        // Basic
        A_raw = 5'd5; B_raw = 5'd5; #20;  // 6

       
        // =========================
        // MULTIPLICATION TESTS
        // =========================
        opcode = 2'b10;

        // Basic
        A_raw = 5'd5; B_raw = 5'd5; #20;   // 12

      

        $stop;
    end

endmodule