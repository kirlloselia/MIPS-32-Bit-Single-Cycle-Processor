module ALU_control (
    input [2:0] ALUOp,
    input [5:0] funct_field,
    output reg [3:0] sel
);
    
	 always @(*) begin
		 case (ALUOp)
			  3'b000: sel = 4'b0010; // lw, sw addr calc, addi
			  3'b001: sel = 4'b0110; // beq comp
			  3'b010: begin
					case (funct_field)
						 6'd32: sel = 4'b0010; // add
						 6'd34: sel = 4'b0110; // sub
						 6'd36: sel = 4'b0000; // and
						 6'd37: sel = 4'b0001; // or
						 6'd42: sel = 4'b0111; // slt
						 6'd39: sel = 4'b1000; // nor
						 6'd38: sel = 4'b1001; // xor
						 6'd0:  sel = 4'b1110; // sll
						 6'd2:  sel = 4'b1101; // srl
						 6'd3:  sel = 4'b1111; // sra
						 default: sel = 4'bxxxx; // undefined funct_field
					endcase
			  end
			  3'b011: sel = 4'b1011;    // lui
           3'b100: sel = 4'b0001;    //ori
           3'b101: sel = 4'b0000;    //andi
           3'b110: sel = 4'b1001;    //xori
           3'b111: sel = 4'b0111;    //slti
              

			  default: sel = 4'bxxxx; // undefined ALUOp
		 endcase
	end

endmodule


/*always @(*) begin
        if (ALUOp==2'b00) begin
            sel =4'b0010;   //lw, sw addr calc
        end
        else if (ALUOp==2'b01) begin
            sel =4'b0110;   //beq comp
        end
        else if (ALUOp==2'b10) begin
           if (funct_field==32) sel =4'b0010;       //add
           else if (funct_field==34) sel =4'b0110;  //sub
           else if (funct_field==36) sel =4'b0000;  //and
           else if (funct_field==37) sel =4'b0001;  //or
           else if (funct_field==42) sel =4'b0111;  //slt
           else if (funct_field==39) sel =4'b1100;  //nor
           else if (funct_field==38) sel =4'b0011;  //xor
           else if (funct_field==0) sel =4'b1000;  //sll
           else if (funct_field==2) sel =4'b1001;  //srl
           else if (funct_field==3) sel =4'b1010;  //sra
           else sel = 4'bx;
        end
        else if (ALUOp==2'b11) begin
            sel =4'b1111;  //lui
        end
        else begin
            sel = 4'bx;
        end
    end
	 */