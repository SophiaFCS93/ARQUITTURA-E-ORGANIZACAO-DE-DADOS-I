module ControlUnit(Opcode, RegWrite, ALUSrc, ALUOp, 
	RegDst, Branch, MemRead, MemtoReg, MemWrite);
    input [5:0] Opcode;      
    
    output RegWrite;     
    output ALUSrc;
	 output RegDst;
	 output Branch;
	 output MemRead;
	 output MemtoReg;
	 output MemWrite;
    output [1:0] ALUOp;

	 wire op5, op4, op3, op2, op1, op0;
    assign {op5, op4, op3, op2, op1, op0} = Opcode;
   
	
	  
	  assign addi     = (~op5 & ~op4 & op3 &  ~op2 & ~op1 & ~op0);
	  
	  assign RegDst	 =  (~op5 & ~op4 & ~op3 & ~op2 & ~op1 & ~op0);          
     assign ALUSrc   = ( op5 & ~op4 & ~op3 & ~op2 &  op1 &  op0) | 
	  ( op5 & ~op4 &  op3 & ~op2 &  op1 &  op0) | (~op5 & ~op4 & op3 &  ~op2 & ~op1 & ~op0);           
     assign RegWrite =  (~op5 & ~op4 & ~op3 & ~op2 & ~op1 & ~op0) | 
	  ( op5 & ~op4 & ~op3 & ~op2 &  op1 &  op0) | (~op5 & ~op4 & op3 &  ~op2 & ~op1 & ~op0);      
     assign ALUOp    = {RegDst, Branch};
	  assign Branch = (~op5 & ~op4 & ~op3 &  op2 & ~op1 & ~op0);
	  assign MemRead = ( op5 & ~op4 & ~op3 & ~op2 &  op1 &  op0);
	  assign MemtoReg = ( op5 & ~op4 & ~op3 & ~op2 &  op1 &  op0);
	  assign MemWrite = ( op5 & ~op4 &  op3 & ~op2 &  op1 &  op0);
	  
endmodule
