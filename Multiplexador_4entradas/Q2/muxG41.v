//2.Implemente o circuito de um multiplexador com 4 entradas, um seletor e uma saída.

module muxG41 (input [1:0]SW, output [0:6]HEX0); 
// declara o módulo "muxG41" com uma entrada de 2 bits "SW" e uma saída de 7 bits "HEX0" para controlar um display de 7 segmentos.
 
    decodificador dec_unidades (SW, HEX0);
	 // instancia o módulo "decodificador", conectando "SW" como entrada e "HEX0" como saída.


endmodule // finaliza module


module decodificador ( entrada, segmentos );

input [1:0] entrada;// define a entrada de 2 bits chamada "entrada".
output reg [0:6] segmentos;// define a saída registrada de 7 bits chamada "segmentos", que será usada para controlar os segmentos do display.
 
 always@(*) begin	//bloco "always" que será acionado sempre que a entrada "entrada" mudar de valor.

	case ({entrada}) // concatenar
		
		4'b00:	segmentos = 7'b0000001; // quando "entrada" é 2'b00, define os segmentos para exibir o número 0 no display.
		4'b01:	segmentos = 7'b1001111; // quando "entrada" é 2'b01, define os segmentos para exibir o número 1 no display.
		4'b10:	segmentos = 7'b0010010; // quando "entrada" é 2'b10, define os segmentos para exibir o número 2 no display.
		4'b11:	segmentos = 7'b0000110; // quando "entrada" é 2'b11, define os segmentos para exibir o número 3 no display.
		default:	segmentos = 7'b1111111; //// caso o valor de "entrada" não esteja listado, desliga todos os segmentos do display.
	
	endcase // finaliza a estrutura "case".
end // finaliza o bloco "always"	

endmodule 

/* MUX TRADICIONAL SOPHIA

// 4 entradas: in1, in2, in3, in4
// seletor: sel que pode assumir os valores 00, 01, 10, 11
// saída: out

//usei o mesmo racicionio do exercicio 1
//O QUE EU FIZ? 
// - o módulo muxG41 é um multiplexador 4:1 que direciona uma das 4 entradas de 8 bits para a saída com base em um seletor.
// - converte o valor binário selecionado em formato decimal
// - exibe os dígitos nos displays

module muxG41 (in1, in2, in3, in4, sel, out);
    
	 input [3:0] in1, in2, in3, in4; // 4 entradas de dados
    input [1:0]sel; // seletor que determina qual das entradas será direcionada para a saida
    output reg [3:0] out; // saida do mux: o valor da saida será igual a uma das entradas, dependendo do valor do seletor

    always @(*) begin
        case (sel)
           2'b00 : out = in1; 
           2'b01 : out = in2;
           2'b10 : out = in3;
           2'b11 : out = in4;
           default: out = 8'b0; // caso o seletor esteja fora das 4 combinações esperadas
        endcase
    end
endmodule

/*uma opção seria usar: 
SW[7:0] para controlar os valores das entradas in1, in2, in3, e in4
SW[9:8] para ceterminar qual entrada será selecionada
LEDR[7:0] para exibir a saída do multiplexador*/ 