#Suponha o trecho de código a seguir escrito em linguagem de alto nível. Transcreva-o para linguagem assembly MIPS. 
#Dica: use sucessivas somas para realizar a operação de multiplicação. 
#Int A[8];
#int B[16];
#for (int i=0; i<16; i++){
#cout << “Informe um número “;
#cin >> B[i];}
#int i=0, j=0, x=1;
#while (i < 16) {
#x = x * B[i];
#A[j] = B[i];
#i = i + 2;}
#cout << “O valor de x e o produto de todas as posições de A“ << x;

.data
   	msg1: .asciiz "Informe um número: " 						# pede ao usuario para inserir um numero
    	msg2: .asciiz "O valor de x e o produto de todas as posicoes de A: "  		# mensagem de saida: para mostrar o resultado gerado
    	newline: .asciiz "\n" 								# imprime umma linha para melhorar a estética
    
    	vetorB: .word 0:16            # espaço para vetor B (16 inteiros * 4 bytes = 64 bytes)
    	vetorA: .word 0:8           # Espaço para vetor A (8 inteiros * 4 bytes = 32 bytes)

.text
	# BLOCO1
	# loop para fazer o comando FOR do código dado: Solicita os valores do vetor B[16]
    	li $t0, 0                # $t0 = i, contador do loop for
    	la $t7, vetorB           # carrega o endereço base de vetorB em $t7
	
for_loop:
    	li $t6, 16 
    	# carrega o valor 16 em $t6 para comparação
    	beq $t0, $t6, inicio_processamento 	# se i == 16, sai do loop for e inicia o while
    	# caso contrário, permanece no loop 
    	# exibe a mensagem "Informe um número: "
    	li $v0, 4                      # chamada para imprimir uma string
   	la $a0, msg1			# carrega a mensagem de entrada msg1
   	syscall
    	# lê o número do usuário e armazena em B[i]
    	li $v0, 5                # código para ler um inteiro
    	syscall
   	sll $t1, $t0, 2          # calcula o endereço de B[i] = i * 4 bytes (multiplica por 4)
   	add $t1, $t1, $t7     # ajusta o endereço base de B
   	sw $v0, 0($t1)           # armazena o valor lido em B[i], no caso, em $t1

   	# incrementa i e volta ao início do loop for
    	addi $t0, $t0, 1         # i++
   	j for_loop

# BLOCO 2: loop do while
inicio_processamento:
    	li $t0, 0                # inicializa i = 0 para o while
   	li $t2, 0                # inicializa j = 0
    	li $t3, 1                # inicializa x = 1
    	li $t6, 16               # valor fixo de 16 para comparação
    	la $t8, vetorA           # carrega o endereço base de vetorA em $t8

percorrer_vetor:
    	beq $t0, $t6, exit         # se i == 16, sai do while

    	# x = x * B[i] (multiplicação feita com somas sucessivas)
    	sll $t1, $t0, 2          	# calcula o endereço de B[i] = i * 4 bytes
    	add $t1, $t1, $t7         	# ajusta o endereço base de B
    	lw $t4, 0($t1)           	# carrega B[i] em $t4

    	# multiplicação x = x * B[i] usando somas sucessivas
    	# inicializa $t5 para contador de multiplicações
    	li $t5, 0		# contador de multiplicação
    	li $t9, 0              	# acumulador inicializado como zero               

multiplicacao:
    	beq $t5, $t4, produto_calculado 	# se o contador atingir B[i], finaliza a multiplicação
    	add $t9, $t9, $t3        	# x = x + x
    	addi $t5, $t5, 1         	# incrementa o contador
    	j multiplicacao

produto_calculado:
	add $t3, $t9, $zero      # coloca o resultado da multiplicação em x
   	# A[j] = B[i]
   	sll $t1, $t2, 2          	# calcula o endereço de A[j] = j * 4 bytes
    	add $t1, $t1, $t8         	# ajusta o endereço base de A
    	sw $t4, 0($t1)           	# armazena B[i] em A[j]

    	# incrementa i e j
    	addi $t0, $t0, 2         	# i = i + 2
    	addi $t2, $t2, 1         	# j = j + 1
    	j percorrer_vetor

#BLOCO DE SAÍDA
exit:
    	# exibe o resultado: "O valor de x e o produto de todas as posições de A: "
    	li $v0, 4                	# chamada para imprimir uma string
    	la $a0, msg2		  	# carrega a mensagem de saida msg2
   	syscall

    	# Exibe o valor de x
    	add $a0, $t3, $zero      	# Substitui move: Coloca o valor de x em $a0
    	li $v0, 1
    	syscall

    	# Nova linha para finalizar
    	li $v0, 4                 	# chamada para imprimir uma string
    	la $a0, newline		  	# carrega a quebra de linha
    	syscall

   	# Finaliza o programa
    	li $v0, 10
    	syscall
