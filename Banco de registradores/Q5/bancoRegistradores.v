/*Enunciado: Faça uma implementação parametrizável de um banco de registradores composto por 32 registradores com capacidade de armazenamento de 32 bits cada.
Use a interface a seguir para construir o módulo que está no arquivo em pdf.

// INSPIRAÇÃO: https://medium.com/@francisquini/projetando-um-processador-simples-em-verilog-ea1b67f36da2*/

module bancoRegistradores ( HEX0, HEX1, HEX2, SW);
	input [17:0]SW;
	reg [4:0] Read1,Read2,WriteReg; //registradores para leitura e escrita
	reg  WriteData; //controle de escrita de dados
	reg RegWrite; // controle de habilitação de escrita no registrador
	output reg [0:6]HEX0, HEX1, HEX2;
	reg [31:0] Data1, Data2;// dados lidos ou escritos 
   reg [31:0] registradores [31:0];
	//reg [31:00] indica que cada elemento no banco de registradores é uma palavra de 32 bits
	//registradores [31:00] indica que o banco de registradores contém 32 elementos

    //inicialização dos registradores
    integer i; //integer é um tipo de dado que representa números inteiros
   
	
initial begin
	//inicializa os registradores
	for (i = 0; i < 32; i = i + 1)
		registradores[i] = 32'b0; // cada registrador recebe 0
    end

	 
	//leitura assíncrona
	//atualiza os valores de Data1 com base no valor dos switches
    always @(posedge SW[16]) begin
		  WriteData = SW[8]; //sinal de controle para determinar se o dado será atualizado
		  if (WriteData)begin 
				Data1 = {28'b0, SW[7:4]};//extrai 4 bits dos switches e preenche com 0
		 end		
    end

	
	//escrita sincronizada com o clock
	//executado na borda positiva do sinal do clock
    always @(posedge SW[17]) begin
		RegWrite = SW[9]; // controle para habilitar escrita no registrador
		WriteReg = SW[2:0]; //seleciona o registrador a ser escrito com base nos 3 bits menos significativos
    	 
		if (RegWrite) //verifica se a escrita esta habilitada
			registradores[WriteReg] <= Data1; // escreve o valor de Data1 no registrador selecionado
		end
	
		//atualização dos displays: de forma contínua
		//bloco executado sempre que há uma mudança nos valores
	always @(*) begin
		HEX0 = get_hex(registradores[WriteReg][4:0]); // mostra os 5 bits menos significativos do dado armazenado
      HEX1 = get_hex(Data1[4:0]); //mostra os 5 bits menos significativos do dado a ser armazenado
		HEX2 = get_hex(WriteReg[2:0]);//mostra o índice do registrador
    end
	 

	 //função para converter valores em dígitos no display de 7 segmentos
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
            default: get_hex = 7'b0000001;  // caso invalido, exibe o valor 0
        endcase //finaliza o case
    endfunction //finaliza a função
endmodule 