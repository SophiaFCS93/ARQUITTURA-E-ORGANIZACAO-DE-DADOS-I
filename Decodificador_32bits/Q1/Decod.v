


module Decod (input [6:0] SW, output [0:6] HEX0, output [3:0] DECIMAL);
// declara o módulo principal "Decod" com uma entrada de 7 bits "SW", uma saída de 7 bits "HEX0" para os segmentos do display
// e uma saída de 4 bits "DECIMAL" para exibição adicional.

assign DECIMAL = SW[3:0]; // atribui os 4 bits menos significativos de "SW" à saída "DECIMAL".

DecodInstancia decodd_inst (
// instancia o módulo "DecodInstancia" dentro do módulo principal "Decod".

    .entradaBin(SW), // conecta a entrada "SW" ao sinal "entradaBin" do módulo instanciado.
    .outputSegmentos(HEX0) // conecta a saída "outputSegmentos" do módulo instanciado à saída "HEX0".
);

endmodule // fim do módulo principal "Decod".

module DecodInstancia( input [6:0] entradaBin, output reg [0:6] outputSegmentos);
// declara o módulo "DecodInstancia" com uma entrada de 7 bits "entradaBin" e uma saída registrada de 7 bits "outputSegmentos",
// responsável por mapear valores binários para os segmentos do display de 7 segmentos.

always @* begin // define um bloco "always" que será acionado sempre que "entradaBin" mudar de valor.

    case (entradaBin)
    // define uma estrutura de "case" para mapear cada valor de "entradaBin" ao padrão correspondente no display de 7 segmentos.

            8'b00000000: outputSegmentos = 7'b0000001; // exibe o número 0 no display.
            8'b00000001: outputSegmentos = 7'b1001111; // exibe o número 1 no display.
            8'b00000010: outputSegmentos = 7'b0010010; // exibe o número 2 no display.
            8'b00000011: outputSegmentos = 7'b0000110; // exibe o número 3 no display.
            8'b00000100: outputSegmentos = 7'b1001100; // exibe o número 4 no display.
            8'b00000101: outputSegmentos = 7'b0100100; // exibe o número 5 no display.
            8'b00000110: outputSegmentos = 7'b0100000; // exibe o número 6 no display.
            8'b00000111: outputSegmentos = 7'b0001111; // exibe o número 7 no display.
            8'b00001000: outputSegmentos = 7'b0000000; // exibe o número 8 no display.
            8'b00001001: outputSegmentos = 7'b0000100; // exibe o número 9 no display.
            default: outputSegmentos = 7'b1111111; // caso padrão: desliga todos os segmentos do display.
    endcase // fim da estrutura "case".
end // fim do bloco "always".

endmodule


