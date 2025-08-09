//tentativa código sophia
//módulo parametrizável de Memória de Instruções

module memoriaInstrucoes #(parameter MEM_SIZE = 32, ADDR_WIDTH = 5, DATA_WIDTH = 8)
 (input [ADDR_WIDTH-1:0] readAddress,output reg [31:0] instruction);

	reg [DATA_WIDTH-1:0] memory [0:MEM_SIZE-1]; //declara a memória

    
	initial begin//inicializa a memória com instruções de exemplo
		memory[0] = 8'h10; memory[1] = 8'h20; memory[2] = 8'h30; memory[3] = 8'h40;
      memory[4] = 8'h50; memory[5] = 8'h60; memory[6] = 8'h70; memory[7] = 8'h80;
      memory[8] = 8'h90; memory[9] = 8'hA0; memory[10] = 8'hB0; memory[11] = 8'hC0;
      memory[12] = 8'hD0; memory[13] = 8'hE0; memory[14] = 8'hF0; memory[15] = 8'h00;
	end
   
	always @(*) begin// lê a instrução da memória
		instruction = {memory[readAddress+3], memory[readAddress+2], memory[readAddress+1], memory[readAddress]};
	end

endmodule


//contador de PC (Program Counter)
module countPC (input [4:0] pcin,input reset, clock,output reg [4:0] pcout);
    always @(posedge clock or posedge reset) begin
        if (reset)
            pcout <= 0; //reset para o endereço inicial
        else
            pcout <= pcin; //atualiza o PC com o valor de entrada
    end
endmodule


//somador de 5 bits
module somador5bits (input [4:0] a,input [4:0] b,input ci,output co,output [4:0] s);
    assign {co, s} = a + b + ci; // soma os operandos
endmodule


//módulo principal para exibir o PC no display de sete segmentos
module topDisplay (input clock,input reset,output [6:0] seg,output [3:0] an);
    wire [4:0] pcin, pcout, pcIncremented;
    wire co;
    
    countPC pc_counter(.pcin(pcIncremented), .reset(reset), .clock(clock),.pcout(pcout));//instancia o contador do PC
    somador5bits pc_incrementer(.a(pcout),.b(5'b00001),.ci(1'b0),.co(co),.s(pcIncremented));//instancia o somador para incrementar o PC
    display7seg display(.value(pcout[3:0]), .seg(seg), .an(an));//conversão do PC para display de sete segmentos
endmodule

//módulo de conversão para display de sete segmentos
module display7seg ( input [3:0] value, output reg [6:0] seg,output reg [3:0] an);
    always @(*) begin
        case (value)
            4'h0: seg = 7'b1000000;
            4'h1: seg = 7'b1111001;
            4'h2: seg = 7'b0100100;
            4'h3: seg = 7'b0110000;
            4'h4: seg = 7'b0011001;
            4'h5: seg = 7'b0010010;
            4'h6: seg = 7'b0000010;
            4'h7: seg = 7'b1111000;
            4'h8: seg = 7'b0000000;
            4'h9: seg = 7'b0010000;
            4'hA: seg = 7'b0001000;
            4'hB: seg = 7'b0000011;
            4'hC: seg = 7'b1000110;
            4'hD: seg = 7'b0100001;
            4'hE: seg = 7'b0000110;
            4'hF: seg = 7'b0001110;
            default: seg = 7'b1111111;
        endcase
        an = 4'b1110; // Ativa o primeiro display
    end
endmodule 