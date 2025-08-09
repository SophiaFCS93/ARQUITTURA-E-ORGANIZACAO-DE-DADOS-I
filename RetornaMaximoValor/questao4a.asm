# Implemente recursivamente uma função Max que retorne o maior valor
# armazenado em um vetor V, contendo n números inteiros armazenados 
# em memória (mínimo de 10 elementos).

.data
Vetor_int: .word 0:49              
msg1: .asciiz "Digite um numero: "
resultado: .asciiz "O maior valor armazenado no vetor de inteiros é: "

.text
MAIN:
    	la $t0, Vetor_int     	# carrega o endereço base do vetor no registrador $t0
    	addi $t2, $zero, 0   	# inicializa índice em 0

LOOP_INPUT: #loop das entradas 
#o vetor V possui 10 posições e está vazio
# que essa label precisa fazer? 
# exibir "Digite o valor para a posição atual:". Se o usuário digita 5, o valor 5 é salvo na posição V[0]
# incrementar o índice e avança para V[1]
# repetir o processo até que o vetor esteja completamente preenchido
# trabalhando com vetor FIXO de 10 posições, logo o loop vai se retpeir 10x
# quando todas as posições estiverem  preenchidas, o loop termina e o programa segue para a próxima etapa.
    	li $v0, 4		# prepara para imprimir mensagem
    	la $a0, msg1           	# carrega a mensagem
    	syscall               	# chamada do sistema para imprimir mensagem

    	li $v0, 5    	   	# para ler inteiro
    	syscall               	# chamada do sistema para leitura
    	sw $v0, 0($t0)        	# salva valor no vetor
    	addi $t0, $t0, 4      	# incrementa para a próxima posição do vetor

    	addi $t2, $t2, 1      	# incrementa índice
    	slti $t3, $t2, 10     	# verifica se índice < 10
    	bne $t3, $zero, LOOP_INPUT #volta ao início do loop se ainda não terminou

    	jal MAX               	# chama a função MAX para encontrar o maior valor

    	add $s0, $zero, $v0   	# salva o maior valor em $s0

    	li $v0, 4    		# prepara para imprimir mensagem
    	la $a0, resultado     	# carrega a mensagem
    	syscall               	# chamada do sistema para imprimir mensagem

    	add $a0, $zero, $s0   	# coloca o maior valor em $a0 para impressão
    	li $v0, 1    		# prepara para imprimir inteiro
    	syscall               	# chamada do sistema para imprimir o maior valor

    	j EXIT                	# vai para a saída do programa

MAX:
# Oq quero? 
# assumir que o maior valor inicial é o primeiro elemento do vetor
# percorrer o vetor e comparar cada elemento com o maior valor atual
# substituir o maior valor sempre que encontrar um número maior
# o maior valor encontrado no vetor é devolvido no registrador $v0

	# reserva espaço na pilha para salvar registros importantes
    	sub $sp, $sp, 8       # ajusta espaço na pilha
    	sw $ra, 4($sp)        # salva o endereço de retorno na pilha
    	sw $t0, 0($sp)        # salva o endereço base do vetor na pilha

	# inicializa um registrador para guardar o maior valor encontrado
    	la $t5, Vetor_int     # carrega o endereço base do vetor em $t5
    	lw $s2, 0($t5)        # assume o primeiro elemento como o maior

	# índice para iterar pelo vetor
    	addi $t2, $zero, 1    # inicializa índice em 1 (já usamos o primeiro elemento)

LOOP_MAX:# percorrer todas as posições do vetor, comparando o valor atual com o maior valor encontrado até o momento
    	#avança para a próxima posição do vetor
    	addi $t5, $t5, 4      # incrementa para a próxima posição
    	lw $s1, 0($t5)        # carrega o valor atual do vetor

	# compara o valor atual com o maior valor encontrado ($s2)
   	slt $t6, $s2, $s1     		# verifica se $s2 < $s1
    	beq $t6, $zero, CONTINUE  	# Se $s2 >= $s1, pula para a próxima iteração
    	add $s2, $s1, $zero   		# Atualiza $s2 com o novo maior valor

CONTINUE: # incrementa o índice e verifica se já percorreu todas as 10 posições
    	addi $t2, $t2, 1      		# incrementa índice
    	slti $t7, $t2, 10     		# verifica se índice < 10
    	bne $t7, $zero, LOOP_MAX 	# se indice <10, continua o loop 

    	add $v0, $zero, $s2   # coloca o maior valor no $v0 para retorno

	#os valores salvos na pilha são restaurados e a execução retorna para o ponto de chamada
    	lw $t0, 0($sp)        # recupera o endereço base do vetor
    	lw $ra, 4($sp)        # recupera o endereço de retorno
    	addi $sp, $sp, 8      # ajusta a pilha de volta
    	jr $ra                # retorna para a chamada

EXIT:
    addi $v0, $zero, 10   
    syscall               