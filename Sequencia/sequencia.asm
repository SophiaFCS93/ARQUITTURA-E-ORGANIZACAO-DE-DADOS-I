# Faça um programa que receba um número de termos (N) para mostrar a seguinte sequência de valores na ordem crescente 1 2 4 6 8 10 12...

.data 
	msg1: .asciiz "Digite o valor de N: "  #-------------------- pede ao usuario o valor de N 
	msg2: .asciiz "Sequencia: " #------------------------------ msg que vem acompanhada da sequencia
	space: .asciiz " "  #------------------------------ vai dar um espaço entre os numeros da sequencia
	novalinha: .asciiz "\n" #------------------------------ imprime umma linha para que o programa fique esteticamente mais bonito

.text
	# SOLICITA AO USUARIO O VALOR DE N
	li $v0, 4             # chamada para imprimir uma string
	la $a0, msg1          # carrega a mensagem de entrada msg1
	syscall               # chama o serviço de impressão: exibe "Digite o valor de N: "

	# LE O VALOR DE N INSERIDO PELO USUARIO
	li $v0, 5             # lê inteiro
	syscall               # chama o serviço de leitura para ler a entrada do usuario
	add $t0, $v0, $zero   # armazena o valor de N em $t0 = $t0=$v0+0, o que nao altera a entrada do usuario

	# IMPRIME A MSG2 NA TELA
	li $v0, 4             # chamada para imprimir uma string
	la $a0, msg2          # arrega a mensagem da saída
	syscall               # chama o serviço de impressão: exibe "Sequencia: "

	# o primeiro numero da sequencia SEMPRE será 1, independente de n
	# os outros valores são pareres a partir de 2
	# IMPRIME O PRIMEIRO TERMO DA SEQUENCIA
	li $a0, 1             # coloca o valor 1 em $a0
	li $v0, 1             # código para imprimir um inteiro
	syscall               # chama o serviço de impressão para o primeiro termo da sequência

	#para fazer o loop, algumas variáveis auxiliares são importantes
	li $t2, 2             # próximo termo da sequência é 2
	li $s0, 1             # contador inicializado em 1 --- se fosse em c sera um count

loop:
	beq $s0, $t0, exit    # se $s0 == $t0 (N), sai do loop
	# verificar se contador atingiu o valor da entrada do usuario (N)
	# se o valor de $s0 e $t0 for igual, saia do loop e finaliza o programa
	
	#CONTUDO.... 
	#caso os termos sejam diferentes: 	
	# imprimir o espaço antes do próximo termo
	li $v0, 4             # chamada para imprimir uma string
	la $a0, space         # carrega o espaço
	syscall               # chama o serviço de impressão do espaço

	# imprimir o próximo termo da sequência
	add $a0, $t2, $zero   # coloca o termo atual em $a0 para impressão
	li $v0, 1             # serviço para imprimir inteiro
	syscall               # imprime o termo atual

	# calcular o próximo termo
	add $t2, $t2, 2       # incrementa o termo atual em 2

	# incrementa o contador e continua o loop
	add $s0, $s0, 1       # incrementa o contador
	j loop                # volta ao início do loop

exit:
	# Imprime uma nova linha
	li $v0, 4             # chamada para imprimir uma string
	la $a0, novalinha     # carrega nova linha
	syscall               # imprime nova linha
	# para ficar esteticamente bonito
	
	# BLOCO DE SAIDA DO PROGRAMA
	li $v0, 10
	syscall