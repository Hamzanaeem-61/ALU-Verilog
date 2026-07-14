Read Me  
5-bit Arithmetic Logic Unit (ALU) Project  

Overview  
This project implements a 5-bit Arithmetic Logic Unit (ALU) using Verilog HDL. The ALU is designed as a part of a digital system that performs basic arithmetic operations including Addition, Subtraction, and Multiplication, with registered inputs to ensure synchronous operation.

The design follows a modular approach, separating functional units such as registers, adder, subtractor, multiplier, and the top-level ALU controller.

Features  
* 5-bit input operands (A and B)  
* Registered inputs (synchronous design)  
* Supports three operations:  
  * Addition  
  * Subtraction (2’s complement method)  
  * Multiplication (shift-and-add method)  
* Opcode-based operation selection  
* Synthesizable Verilog code  

Module Description  

1. d_register  
A parameterized D flip-flop register used for:  
* Input synchronization (A and B)  
* Reset functionality  

2. adder  
Performs 5-bit binary addition.  
* Outputs 5-bit sum  
* Produces carry-out bit  

3. subtractor  
Performs subtraction using 2’s complement method.  
* Computes B complement and adds to A  
* Outputs 5-bit difference  
* Produces carry-out bit  

4. shift_add_multiplier  
Implements multiplication using shift-and-add technique.  
* Generates partial products based on bits of operand B  
* Each partial product is shifted accordingly  
* Final product is obtained by summing all partial products  
Output: 10-bit product  

5. alu_top (Main ALU Module)  
Integrates all components and controls operation using opcode and a simple FSM.

OpCode Operation  
00 Addition  
01 Subtraction  
10 Multiplication  
11 Default (0)  

Data Flow:  
1. Inputs are registered (A and B)  
2. Arithmetic units compute results in parallel  
3. FSM selects operation based on opcode  
4. Final result is driven to output  

6. alu_tb (Testbench)  
Used for functional simulation of the ALU.

Test cases included:  
* Addition (5 + 3)  
* Subtraction (10 - 4)  
* Multiplication (4 × 3)  
* Edge cases including zero and maximum values  

A clock signal is generated with a 10ns period for synchronous testing.  

Design Methodology  
* Synchronous design using clock edge triggering  
* Modular architecture for clarity and reusability  
* Combinational logic for arithmetic units  
* FSM-based control for operation selection  
* Sequential registers for input synchronization  

Timing Characteristics  
* Inputs are registered, introducing a 1-cycle latency  
* ALU output depends on FSM state transitions  
* Operation result is available after state update  

Simulation  
The design is verified using a Verilog testbench.  

Simulation Tool:  
* ModelSim / QuestaSim  

Verification Steps:  
1. Apply test inputs  
2. Observe opcode-based operation selection  
3. Verify correct output after clock cycles  

File Structure  
ALU_Project  
├── d_register.v  
├── adder.v  
├── subtractor.v  
├── shift_add_multiplier.v  
├── alu_top.v  
├── alu_tb.v  
└── README.md  

Requirements  
* Verilog HDL compatible simulator (ModelSim / QuestaSim / Vivado)  
* Basic understanding of digital logic design  

How to Run Simulation  
1. Compile all Verilog files  
2. Set alu_tb as the top module  
3. Run simulation  
4. View waveform outputs for verification  

Conclusion  
This project demonstrates the design and implementation of a simple 5-bit ALU using Verilog. It highlights key digital design concepts such as modular design, synchronous input registration, arithmetic unit design, and hardware-level multiplication using shift-and-add technique.  

Author Notes  
This design is suitable for FPGA implementation and can be extended with additional operations such as AND, OR, XOR, and shift operations for a more advanced ALU.
