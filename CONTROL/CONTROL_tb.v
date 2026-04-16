`timescale 1ns/1ps

module CONTROL_tb;
  // Testbench signals
  reg  [5:0] instruc;
  wire       RegDst, Jump, Branch, MemRead, MemtoReg, MemWrite, ALUSrc, RegWrite;
  wire [2:0] ALUOp;

  // Instantiate the DUT (Device Under Test)
  CONTROL dut (
    .instruc   (instruc),
    .RegDst    (RegDst),
    .Jump      (Jump),
    .Branch    (Branch),
    .MemRead   (MemRead),
    .MemtoReg  (MemtoReg),
    .MemWrite  (MemWrite),
    .ALUSrc    (ALUSrc),
    .RegWrite  (RegWrite),
    .ALUOp     (ALUOp)
  );

  // Display signal values whenever they change
  initial begin
    $monitor("Time=%0t | instruc=%0d -> RegDst=%b, Jump=%b, Branch=%b, MemRead=%b, MemtoReg=%b, MemWrite=%b, ALUSrc=%b, RegWrite=%b, ALUOp=%b",
             $time, instruc, RegDst, Jump, Branch, MemRead, MemtoReg, MemWrite, ALUSrc, RegWrite, ALUOp);
  end

  // Stimulus: drive each relevant opcode
  initial begin
    // lw
    instruc = 6'd35; #10;
    // sw
    instruc = 6'd43; #10;
    // j
    instruc = 6'd2;  #10;
    // beq
    instruc = 6'd4;  #10;
    // lui
    instruc = 6'd15; #10;
    // addi
    instruc = 6'd8;  #10;
    // andi
    instruc = 6'd12; #10;
    // ori
    instruc = 6'd13; #10;
    // xori
    instruc = 6'd14; #10;
    // slti
    instruc = 6'd10; #10;
    // Example "R-type" or leftover (if opcode=0 is used in your design)
    instruc = 6'd0;  #10;
    // Some unused opcode to trigger default
    instruc = 6'd63; #10;


  end

endmodule
