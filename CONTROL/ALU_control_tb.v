`timescale 1ns/1ps

module ALU_control_tb;

  // Testbench signals
  reg  [2:0] ALUOp;
  reg  [5:0] funct_field;
  wire [3:0] sel;

  // Instantiate the DUT (Device Under Test)
  ALU_control dut (
    .ALUOp(ALUOp),
    .funct_field(funct_field),
    .sel(sel)
  );

  // Monitor signal changes
  initial begin
    $monitor("Time=%0t | ALUOp=%b, funct_field=%d -> sel=%b",
             $time, ALUOp, funct_field, sel);
  end

  // Stimulus
  initial begin
    // Test each ALUOp that doesn't depend on funct_field
    // and set funct_field to 0 just to avoid 'x' values
    ALUOp = 3'b000; funct_field = 6'd0; #10;  // lw/sw -> sel=0010
    ALUOp = 3'b001; funct_field = 6'd0; #10;  // beq -> sel=0110
    ALUOp = 3'b011; funct_field = 6'd0; #10;  // lui -> sel=1111
    ALUOp = 3'b100; funct_field = 6'd0; #10;  // ori -> sel=0001
    ALUOp = 3'b101; funct_field = 6'd0; #10;  // andi -> sel=0000
    ALUOp = 3'b110; funct_field = 6'd0; #10;  // xori -> sel=0011
    ALUOp = 3'b111; funct_field = 6'd0; #10;  // addi -> sel=0010

    // Now ALUOp=2 (R-type), cycle through funct_field
    ALUOp = 3'b010;
    funct_field = 6'd32; #10; // add  -> sel=0010
    funct_field = 6'd34; #10; // sub  -> sel=0110
    funct_field = 6'd36; #10; // and  -> sel=0000
    funct_field = 6'd37; #10; // or   -> sel=0001
    funct_field = 6'd42; #10; // slt  -> sel=0111
    funct_field = 6'd39; #10; // nor  -> sel=1100
    funct_field = 6'd38; #10; // xor  -> sel=0011
    funct_field = 6'd0;  #10; // sll  -> sel=1110
    funct_field = 6'd2;  #10; // srl  -> sel=1001
    funct_field = 6'd3;  #10; // sra  -> sel=1010

    // Test an undefined funct_field with ALUOp=2
    funct_field = 6'd63; #10; // should produce sel=xxxx

    // Finally, test an undefined ALUOp
    ALUOp = 3'b101; // we already tested 101, let's try something out of range
    // Actually, since ALUOp is 3 bits, there's no "out of range" beyond 7,
    // but let's drive a typical 'default' scenario anyway:
    ALUOp = 3'b110; #10; // we tested it, but just to confirm the coverage

    // Optional: drive something truly unexpected (like 3'bxxx) in a simulator
    // ALUOp = 3'bxxx; #10;

    $finish;
  end

endmodule
