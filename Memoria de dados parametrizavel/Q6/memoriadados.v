
module memoriadados ( HEX0, HEX1, HEX2, SW);
	input [17:0]SW;
	output reg [0:6]HEX0, HEX1, HEX2;
	reg memWrite, memRead, WData;
	reg [31:0] writeData;
	reg [4:0] address;  
	reg [7:0] memory [31:0];

   integer i; //integer é um tipo de dado que representa números inteiros
   
	initial begin
	//bloco initial é executado uma única vez no início da simulação
	// laço for  vai inicializar todos os 32 memorias com o valor 0
   for (i = 0; i < 32; i = i + 1)
		memory[i] = 32'b0; // inicializa todos os registradores com 0
	end

    //leitura assíncrona
    always @(posedge SW[17]) begin
		writeData = {28'b0, SW[7:4]};	
	end
	
    //exibir na placa, simulando o "ReadWrite"
	 
    always @(posedge SW[16]) begin
		memWrite = SW[10]; // Usar o SW[9] para controlar o clock
      address = SW[3:0]; // 
			 
		if (memWrite) //só faz algo pra armazenar se reconhecer que eu determinei onde armazenar o que ta em data1
			memory[address] <= writeData; // Armazenar em reg o que está em data1
		end
	  
	   always @(posedge SW[14]) begin
		  
         memRead = SW[11]; 
		   address = SW[3:0]; //
			
			if (memRead) //só faz algo pra armazenar se reconhecer que eu determinei onde armazenar o que ta em data1
			HEX1= get_hex(memory[address][4:0]); // EXIBE APÓS ARMAZENAR NO REGISTRADOR
         HEX0 = get_hex(address[4:0]);   
		end

		
		function [0:6] get_hex(input [4:0] value);
        case (value)
            4'b0000: get_hex = 7'b0000001; // 0
            4'b0001: get_hex = 7'b1001111; // 1
            4'b0010: get_hex = 7'b0010010; // 2
            4'b0011: get_hex = 7'b0000110; // 3
            4'b0100: get_hex = 7'b1001100; // 4
            4'b0101: get_hex = 7'b0100100; // 5
            4'b0110: get_hex = 7'b0100000; // 6
            4'b0111: get_hex = 7'b0001111; // 7
            4'b1000: get_hex = 7'b0000000; // 8
            4'b1001: get_hex = 7'b0000100; // 9
            4'b1010: get_hex = 7'b0001000; // A
            4'b1011: get_hex = 7'b1100000; // B
            4'b1100: get_hex = 7'b0110001; // C
            4'b1101: get_hex = 7'b1000010; // D
            4'b1110: get_hex = 7'b0110000; // E
            4'b1111: get_hex = 7'b0111000; // F
            default: get_hex = 7'b0000001;  // Blank for invalid input
        endcase
		  
    endfunction
	 
endmodule 
