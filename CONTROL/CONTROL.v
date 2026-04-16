module CONTROL (
    input [5:0] instruc,
    output reg RegDst, Jump, Branch, MemRead, MemtoReg, MemWrite, ALUSrc, RegWrite,
    output reg [2:0] ALUOp
);
    always @(*) begin
        MemtoReg = MemRead;
        RegDst = ~ALUSrc;
    end
    
    always @(*) begin
        case (instruc)
            35: begin           //lw
                Jump = 1'b0;
                Branch = 1'b0;
                MemRead = 1'b1;
                MemWrite = 1'b0;
                ALUSrc = 1'b1;
                RegWrite = 1'b1;
                ALUOp = 3'b000;
            end
            43: begin           //sw
                Jump = 1'b0;
                Branch = 1'b0;
                MemRead = 1'b0;
                MemWrite = 1'b1;
                ALUSrc = 1'b1;
                RegWrite = 1'b0;
                ALUOp = 3'b000;
            end
            2: begin           //j
                Jump = 1'b1;
                Branch = 1'bx;
                MemRead = 1'b0;
                MemWrite = 1'b0;
                ALUSrc = 1'bx;
                RegWrite = 1'b0;
                ALUOp = 3'bxxx;
            end
            4: begin           //beq
                Jump = 1'b0;
                Branch = 1'b1;
                MemRead = 1'b0;
                MemWrite = 1'b0;
                ALUSrc = 1'b0;
                RegWrite = 1'b0;
                ALUOp = 3'b001;
            end
            15, 8, 12, 13, 14, 10: begin           //immediate: lui, addi, andi, ori, xori, slti
                Jump = 1'b0;
                Branch = 1'b0;
                MemRead = 1'b0;
                MemWrite = 1'b0;
                ALUSrc = 1'b1;
                RegWrite = 1'b1;
                case (instruc)
                    15: ALUOp = 3'b011;  //lui
                    8: ALUOp = 3'b000;  //addi
                    12: ALUOp = 3'b101;  //andi
                    13: ALUOp = 3'b100;  //ori
                    14: ALUOp = 3'b110;  //xori
                    10: ALUOp = 3'b111;  //slti
                    default: ALUOp = 3'bxxx;
                endcase
            end
            0: begin           //R-type: add, sub, and, or, nor, xor, slt, sll, srl, sra
                Jump = 1'b0;
                Branch = 1'b0;
                MemRead = 1'b0;
                MemWrite = 1'b0;
                ALUSrc = 1'b0;
                RegWrite = 1'b1;
                ALUOp = 3'b010;
            end
            default: begin
                Jump = 1'bx;
                Branch = 1'bx;
                MemRead = 1'bx;
                MemWrite = 1'bx;
                ALUSrc = 1'bx;
                RegWrite = 1'bx;
                ALUOp = 3'bxxx;
            end
        endcase
    end
endmodule