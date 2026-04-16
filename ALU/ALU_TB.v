/*`timescale 1ns/1ps
module ALU_TB (
);
    parameter size = 32;
    reg [size-1:0] A, B;
    reg [3:0] sel;
    reg [4:0] shamt;  //shifting
    wire [size-1:0] F;
    wire N, C, V, Z;   //flags
    ALU dut (
        A, B,
        sel,
        shamt,
        F,
        N, C, V, Z
    );
    initial begin
      A=15; B=3; sel=4'b0010; #10;
      sel=4'b0110; #10;

    end
endmodule
*/
`timescale 1ns/1ps

module ALU_TB;
  parameter size = 32;

  // Inputs to the ALU
  reg [size-1:0] A, B;
  reg [3:0]      sel;
  reg [4:0]      shamt;

  // Outputs from the ALU
  wire [size-1:0] F;
  wire            N, C, V, Z;   // Flags: Negative, Carry, Overflow, Zero

  // Instantiate the ALU
  ALU dut (
    A, B,
    sel,
    shamt,
    F,
    N, C, V, Z
  );

  initial begin
    // Initialize shamt for non-shift operations
    shamt = 5'd0;

    //***************************************************************
    // Test 1: Logical Operations
    //***************************************************************

    // AND (sel = 0000): Bitwise AND of two numbers
    sel = 4'b0000;
    A   = 32'hF0F0_F0F0;
    B   = 32'h0FF0_0FF0;
    #10;
    $display("AND: %h & %h = %h, Flags: N=%b, C=%b, V=%b, Z=%b", A, B, F, N, C, V, Z);

    // OR (sel = 0001): Bitwise OR of two numbers
    sel = 4'b0001;
    A   = 32'hF0F0_F0F0;
    B   = 32'h0FF0_0FF0;
    #10;
    $display("OR:  %h | %h = %h, Flags: N=%b, C=%b, V=%b, Z=%b", A, B, F, N, C, V, Z);

    // XOR (sel = 1001): Bitwise XOR of two numbers
    sel = 4'b1001;
    A   = 32'hF0F0_F0F0;
    B   = 32'h0F0F_0F0F;
    #10;
    $display("XOR: %h ^ %h = %h, Flags: N=%b, C=%b, V=%b, Z=%b", A, B, F, N, C, V, Z);

    // NOR (sel = 1x00): Bitwise NOR of two numbers
    sel = 4'b1000;
    A   = 32'hAAAA_AAAA;
    B   = 32'h5555_5555;
    #10;
    $display("NOR: ~( %h | %h ) = %h, Flags: N=%b, C=%b, V=%b, Z=%b", A, B, F, N, C, V, Z);

    //***************************************************************
    // Test 2: Arithmetic Operations (ADD/SUB) with Overflow Checks
    //***************************************************************

    // ADD (sel = 0010): Simple addition (no overflow)
    sel = 4'b0010;
    A   = 32'h0000_0010;
    B   = 32'h0000_0020;
    #10;
    $display("ADD: %h + %h = %h, Flags: N=%b, C=%b, V=%b, Z=%b", A, B, F, N, C, V, Z);

    // ADD with positive overflow: 0x7FFF_FFFF + 1
    A   = 32'h7FFF_FFFF;
    B   = 32'h0000_0001;
    #10;
    $display("ADD (Pos. Overflow): %h + %h = %h, Flags: N=%b, C=%b, V=%b, Z=%b", A, B, F, N, C, V, Z);

    // ADD with negative overflow: 0x8000_0000 + 0xFFFF_FFFF (-1 in 2's complement)
    A   = 32'h8000_0000;
    B   = 32'hFFFF_FFFF;
    #10;
    $display("ADD (Neg. Overflow): %h + %h = %h, Flags: N=%b, C=%b, V=%b, Z=%b", A, B, F, N, C, V, Z);

    // SUB (sel = 0110): Simple subtraction (no overflow)
    sel = 4'b0110;
    A   = 32'h0000_0005;
    B   = 32'h0000_0003;
    #10;
    $display("SUB: %h - %h = %h, Flags: N=%b, C=%b, V=%b, Z=%b", A, B, F, N, C, V, Z);

    // SUB with overflow: 0x8000_0000 - 1 (edge case)
    A   = 32'h8000_0000;
    B   = 32'h0000_0001;
    #10;
    $display("SUB (Overflow): %h - %h = %h, Flags: N=%b, C=%b, V=%b, Z=%b", A, B, F, N, C, V, Z);
	 
	 // SUB neg number 
    A   = 32'h0000_0001;
    B   = 32'h0000_0010;
    #10;
    $display("SUB (neg): %h - %h = %h, Flags: N=%b, C=%b, V=%b, Z=%b", A, B, F, N, C, V, Z);

    //***************************************************************
    // Test 3: Comparison Operation (SLT)
    //***************************************************************

    // SLT (sel = 0111): Set Less Than (signed comparison)
    // Case 1: 1 < 2 should return 1
    sel = 4'b0111;
    A   = 32'h0000_0001;
    B   = 32'h0000_0002;
    #10;
    $display("SLT (1<2): %h < %h = %h", A, B, F);

    // Case 2: -1 < 0 (0xFFFFFFFF is -1 in two's complement)
    A   = 32'hFFFF_FFFF;  // -1
    B   = 32'h0000_0000;
    #10;
    $display("SLT (-1<0): %h < %h = %h", A, B, F);

    // Case 3: 5 is not less than 5 (should return 0)
    A   = 32'h0000_0005;
    B   = 32'h0000_0005;
    #10;
    $display("SLT (5<5): %h < %h = %h", A, B, F);
	 
	// Case 4: 1<16 should return 1
    A   = 32'h0000_0001;
    B   = 32'h0000_0010;
    #10;
    $display("SLT (1<16): %h < %h = %h", A, B, F);

    // Case 5: 5<4 should return 0
    A   = 32'h0000_0005;
    B   = 32'h0000_0004;
    #10;
    $display("SLT (5<4): %h < %h = %h", A, B, F);

    //***************************************************************
    // Test 4: Shift Operations
    //***************************************************************
	
   // SLL (sel = 1110): Shift Left Logical, B holds shift amount
	sel = 4'b1110;
	shamt = 5'd2;
	B   = 32'h0000_0001;  
	#10;
	$display("SLL: %h << %d = %h", B, shamt, F);

	// SRL (sel = 1101): Shift Right Logical, B holds shift amount
	sel = 4'b1101;
	shamt = 32'h0000_0F04;
	B   = 32'h8000_0000;
	#10;
	$display("SRL: %h >> %d = %h", B, shamt, F);

	// SRA (sel = 1111): Shift Right Arithmetic, B holds shift amount
	sel = 4'b1111;
	shamt = 32'h00F0_0004;
	B   = 32'hF000_0000; // Negative value (two's complement)
	#10;
	$display("SRA: %h >>> %d = %h", B, shamt, F);


    //***************************************************************
    // Test 5: Load Upper Immediate (LUI)
    //***************************************************************

    // LUI (sel = 1011): Load upper immediate.
    // Typically, A is a don't care and the lower 16 bits of B are loaded into the upper 16 bits of F.
    sel = 4'b1011;
    A   = 32'd0;
    B   = 32'h0000_1234;  // immediate (only B[15:0] is used)
    shamt = 5'd0;         // not used for LUI
    #10;
    $display("LUI: immediate %h -> %h", B[15:0], F);

    A   = 32'd0;
    B   = 32'h0000_FFFF;  // immediate (only B[15:0] is used)
    shamt = 5'd0;         // not used for LUI
    #10;
    $display("LUI: immediate %h -> %h", B[15:0], F);

  end

endmodule
