# Faça um programa semelhante a uma calculadora com as seguintes rotinas:
#a) Lê Digito: recebe um valor informado pelo usuário; ------------------------------------------------------------- ok
#b) Lê Opção: recebe a opção de operação definida pelo usuário; ---------------------------------------------------- ok
#c) Opção 1: soma dois números; ------------------------------------------------------------------------------------ ok
#d) Opção 2: subtração de dois números; ---------------------------------------------------------------------------- ok
#e) Opção 3: multiplicação de dois números (calculada a partir de sucessivas somas);
#f) Opção 4: exponencial de um número (calculada a partir de sucessivas somas);
#g) Imprime: mostra na tela um valor (resultado)

.data 
menu: .asciiz "\nMenu de Opções:\n1. SOMA.\n2. SUBTRACAO.\n3. MULTIPLICACAO.\n4. EXPONENCIAL\nDigite sua escolha: "
op1: .asciiz "Digite o primeiro número: "
op2: .asciiz "Digite o segundo número: "
resposta:.asciiz "Resultado: "
space: .asciiz " "
newline: .asciiz "\n"
invalido: .asciiz "Opção inválida! Tente novamente.\n"

.text 
MAIN:
	li $v0, 4	   	# para imprimir string
    	la $a0, menu  		#carrega a mensagem MENU
    	syscall 		# chamada para exibir o MENU

    	li $v0, 5   		# para ler um nº inteiro
    	syscall     		# chamada para ler o inteiro inserido pelo usuario
    	add $t0, $zero, $v0  	# armazena N em $t0 
    	
    	#PARA ESSE PROGRAMA, ACHO VIAVEL USAR UMA ESTRUTURA PARECIDA COM O SWITCH/CASE DA LINGUAGEM C
    	# implementação da strutura switch/case
    	beq $t0, 1, CASE1      # se $t0 == 1, vai para o caso 1 : SOMA
    	beq $t0, 2, CASE2      # se $t0 == 2, vai para o caso 2 : SUBTRAÇÃO
    	beq $t0, 3, CASE3      # se $t0 == 3, vai para o caso 3 : MULTIPLICAÇÃO
    	beq $t0, 4, CASE4      # se $t0 == 4, vai para o caso 4 : EXPONENCIAL
    	j DEFAULT_CASE         # caso contrário, vai para o caso default : OPÇÃO INVÁLIDA (EM CASO DE NUMERO DIFERENTE DE 1,2,3 E 4)
    	
CASE1: #SOMA
	li $v0, 4			# para imprimir string
    	la $a0, op1 			# carrega a mensagem solicitando o 1º nº
    	syscall				# chamada para imprimir msg solicitando o 1º nº
    	li $v0, 5  			# lê o inteiro
    	syscall				# chamada para ler o inteiro inserido pelo usuario
    	add $t1, $zero, $v0  		# armazena o 1º nº em $t1

    	li $v0, 4			# para imprimir string
    	la $a0, op2 			# carrega a mensagem solicitando o 2º nº
    	syscall				# chamada para exibir a msg solicitando o 2º nº
    	li $v0, 5			# lê o inteiro
    	syscall				# chamada para ler o inteiro inserido pelo usuario
    	add $t2, $zero, $v0  		# armazena o 2º nº 
    	
    	add $t3, $t2, $t1 		# faz a soma de $t2 e $t1
    	
    	li $v0, 4			# para imprimir string
    	la $a0, resposta		# carrega a mensagem do resultado
    	syscall				# chamada para imprimir msg que antecede o resultado inteiro
    	add $a0, $zero, $t3		# coloca o resultado da adição em $a0
    	li $v0, 1			# impressao de um numero inteiro
    	syscall				# chamada de serviço para imprimir $t3, resultado
    	j MAIN				# volta para o menu principal 

CASE2:# SUBTRAÇÃO
	li $v0, 4			# para imprimir string
    	la $a0, op1 			# carrega a mensagem solicitando o 1º nº
    	syscall				# chamada para imprimir msg solicitando o 1º nº
    	li $v0, 5  			# lê o inteiro
    	syscall				# chamada para ler o inteiro inserido pelo usuario
    	add $t1, $zero, $v0  		# armazena o 1º nº em $t1

    	li $v0, 4			# para imprimir string
    	la $a0, op2 			# carrega a mensagem solicitando o 2º nº
    	syscall				# chamada para exibir a msg solicitando o 2º nº
    	li $v0, 5			# lê o inteiro
    	syscall				# chamada para ler o inteiro inserido pelo usuario
    	add $t2, $zero, $v0  		# armazena o 2º nº 
    	
	sub $t3, $t1, $t2 		# faz a subtração de $t1 e $t2
    	
    	li $v0, 4			# para imprimir string
    	la $a0, resposta		# carrega a mensagem do resultado
    	syscall				# chamada para imprimir msg que antecede o resultado inteiro
    	add $a0, $zero, $t3		# coloca o resultado da adição em $a0
    	li $v0, 1			# impressao de um numero inteiro
    	syscall				# chamada de serviço para imprimir $t3, resultado
    	j MAIN				# volta para o menu principal 
    	
 CASE3: #multiplicação de dois números (calculada a partir de sucessivas somas);
 	li $v0, 4			# para imprimir string
    	la $a0, op1 			# carrega a mensagem solicitando o 1º nº
    	syscall				# chamada para imprimir msg solicitando o 1º nº
    	li $v0, 5  			# lê o inteiro
    	syscall				# chamada para ler o inteiro inserido pelo usuario
    	add $t1, $zero, $v0  		# armazena o 1º nº em $t1

    	li $v0, 4			# para imprimir string
    	la $a0, op2 			# carrega a mensagem solicitando o 2º nº
    	syscall				# chamada para exibir a msg solicitando o 2º nº
    	li $v0, 5			# lê o inteiro
    	syscall				# chamada para ler o inteiro inserido pelo usuario
    	add $t2, $zero, $v0  		# armazena o 2º nº
    	
    	#sucessivas somas para fazer a multiplicação
    	# inicializa variáveis para a multiplicação
    	li $t3, 0               # $t3 será o acumulador que será responsável pelo resultado da multiplicação
    	li $t4, 0               # $t4 será o contador que vai controlar as sucessivas somas

MULT_LOOP:                  # loop para realizar as somas sucessivas
    beq $t4, $t2, MULT_END  # se o contador $t4 == $t2 (número de somas necessárias), sai do loop e vai para label MULT_END
    add $t3, $t3, $t1       # soma $t1 ao acumulador $t3
    addi $t4, $t4, 1        # incrementa o contador $t4
    j MULT_LOOP             # volta ao início do loop
    #o loop vai funcionar até que $t4 == $t2

MULT_END:                   # finaliza a multiplicação
    li $v0, 4               # imprime string
    la $a0, resposta        # carrega a mensagem "Resultado:"
    syscall                 # chamada para exibir a msg
    add $a0, $zero, $t3     # move o resultado da multiplicação ($t3) para $a0
    li $v0, 1               # serviço para imprimir um número inteiro
    syscall                 # chamada que imprime o resultado da multiplicação
    j MAIN                  # retorna ao menu principal

CASE4: #exponencial de um número calculado a partir de sucessivas somas
	li $v0, 4               # imprime string
    	la $a0, op1             # carrega a mensagem solicitando o inteiro (que vai funcionar como a base da operação)
    	syscall                 # chamada para exibir a mensagem
    	li $v0, 5               # lê um nºinteiro
    	syscall                 # chamada para ler o inteiro (que vai funcionar como a base da operação)
    	add $t1, $zero, $v0     # armazena a base em $t1

    	li $v0, 4               # imprime string
    	la $a0, op2             # carrega a mensagem solicitando o inteiro (que vai funcionar como o expoente da operação)
    	syscall                 # chamada para exibir a mensagem
    	li $v0, 5               # lê um número inteiro
    	syscall                 # chamada para armazenar o inteiro que vai ser o expoente
    	add $t2, $zero, $v0     # armazena o expoente em $t2

    	# inicializa variáveis para a exponenciação
    	li $t3, 1               # $t3 será o acumulador do resultado (inicia com 1, pois qualquer número elevado a 0 é 1)
    	li $t4, 0               # $t4 será o contador para controlar as multiplicações

EXP_LOOP: #loop para realizar as multiplicações sucessivas
    	beq $t4, $t2, EXP_END   # se o contador $t4 == $t2 (expoente), sai do loop
    	li $t5, 0               # $t5 será o acumulador para a multiplicação por somas
    	li $t6, 0               # $t6 será o contador interno para a multiplicação

MULT_LOOP2: #loop interno para realizar a multiplicação por somas
    	beq $t6, $t3, MULT_END2  	# se o contador interno $t6 == $t3 (resultado parcial), sai do loop interno
    	add $t5, $t5, $t1       	# soma a base ($t1) ao acumulador $t5
    	addi $t6, $t6, 1        	# incrementa o contador interno $t6
    	j MULT_LOOP2             	# volta ao início do loop interno

MULT_END2:# fim do loop interno
    	add $t3, $zero, $t5     # atualiza $t3 com o resultado da multiplicação por somas
    	addi $t4, $t4, 1        # incrementa o contador externo $t4
    	j EXP_LOOP              # volta ao início do loop externo

EXP_END: #fim da exponenciação
    	li $v0, 4               # imprime string
    	la $a0, resposta        # carrega a mensagem "Resultado:"
    	syscall                 # exibir a mensagem
    	add $a0, $zero, $t3     # move o resultado da exponenciação ($t3) para $a0
    	li $v0, 1               # chamda de serviço para imprimir um número inteiro
    	syscall                 # imprime o resultado da exponenciação
    	j MAIN                  # retorna ao menu principal
    	
#caso default
# caso o usuario insira um nº diferente de 1,2,3 e 4
DEFAULT_CASE:
    	li $v0, 4
    	la $a0, invalido        # informa opção inválida
    	syscall
    	j MAIN			#retorna ao menu principal

# finaliza execução: sai do programa
sair:
    li $v0, 10
    syscall
