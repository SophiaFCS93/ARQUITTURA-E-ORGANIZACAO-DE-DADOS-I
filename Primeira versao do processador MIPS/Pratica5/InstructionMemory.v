module InstructionMemory (
    input wire clk,                // Clock signal
    input wire MemRead,            // Control signal for reading
    input wire MemWrite,           // Control signal for writing
    input  [31:0] address,      // Address to read/write
    input wire [31:0] write_data,   // Data to write, 8 bits
    output reg [31:0] read_data     // Read data output
);

    
    reg [31:0] memory [31:0]; 

    
    initial begin 
       //memory[0] = 32'b00000001000010010010000000100000; // add
       //memory[1] = 32'b00000000010000110110000000100010; // sub
       //memory[2] = 32'b00000000010000110000100000100100; // and
		// memory[3] = 32'b00000000111001010001100000100101; // or
		 
		memory[0]  = 32'b00100000011001100000000000000101;
	   memory[4]  = 32'b00000000011000100011000000100010;
	   memory[8]  = 32'b00100000010000010000000000000110;
		memory[12]  = 32'b00100000010000010000000000000011;	
		memory[16]  = 32'b00100000010000010000000000000001;
		//addi $6, $3, 5 → Soma 5 a $3 e armazena em $6.
		//sub $6, $3, $2 → Subtrai $2 de $3 e armazena em $6.
		//addi $1, $2, 6 → Soma 6 a $2 e armazena em $1.
		//addi $1, $2, 3 → Soma 3 a $2 e armazena em $1.
		//addi $1, $2, 1 → Soma 1 a $2 e armazena em $1.
		
		
		
	
		
      // memory[1] = 32'b00000000110000010011000000100010; // sub 
    end

    always @(*) begin
            read_data = memory[address] ;    // Read data from memory location
    end

endmodule