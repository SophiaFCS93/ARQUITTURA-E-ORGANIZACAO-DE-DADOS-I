// ENUNCIADO: Implemente o circuito de um bloco extensor de sinal.
// Esse bloco deve receber na entrada um sinal de 8 bits e apresentar o mesmo valor, porém estendido para 16 bits.
// Entrada = 0000 0000 0000 0001 __________ Saída = 0000 0000 0000 0000 0000 0000 0000 0001

module Extent ( input wire [7:0] SW,output reg [15:0] LEDR);

always @(*) begin
    // matem os primeiros 8 bits e extende os proximos baseado no  MSB
    LEDR[7:0] = SW;                           // mantem os originais(seja acesos ou apagados)
    if (SW[7]) begin                          // confere o mais significativo
        LEDR[15:8] = 8'b11111111;             // acende os outros sw restantes se for 1
		  
    end else begin
        LEDR[15:8] = 8'b00000000;             // apaga(se estiverem acesos) se for 0
    end
end

endmodule 



/* prog sophia
module extensor (input [7:0]in,output [0:15]out);
  	 assign out = {{8{in[7]}}, in}; // extensão de sinal para 16 bits
endmodule
	 
	 // o valor completo da entrada é replicadoo para formar o valor final de 16 bits
	 
	 // a entrada in é definida como um vetor de 8 bits, o que significa que in[7] é o bit mais significativo e in[0] é o menos significativo
	 // o bit mais significativo é replicado 8 vezes para preencher os 8 bits mais significativos da saída
	 
	 // in[7]é o bit de sinal: 0 indica que o número é positivo e 1 indica que o número é negativo
	 
	 /* CONCATENAÇÃO: In Verilog, concatenation is the process of combining multiple signals, vectors, or values to create a larger signal or vector. 
	 It's a fundamental operation used in digital hardware design to build more complex data structures or connect different signals together.
	 The concatenation operator in Verilog is denoted by {} (curly braces). You can use this operator to concatenate signals or values in a specified order.
	 Here's the basic syntax: ‎{signal1, signal2, signal3, ...}‎
	 FONTE: https://www.digikey.com/en/maker/blogs/2024/verilog-concatenation-part-11-of-our-verilog-series 
	 
	 REPLICAÇÃO: The replication operator is used to replicate a group of bits n times. The number in front of the brackets is known as the repetition multiplier.
	 So for example, in {3{2’b01}} 3 is the repetition multiplier and 2’b01 is what will be replicated 3 times. It is important to note that the repetition multiplier must be a constant. 
	 FONTE: https://nandland.com/replication-operator/  	 */