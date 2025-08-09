#1) Faça um programa em assembly que mostre um menu de opções, receba a opção do usuário e os dados necessários para executar a operação escolhida.
#a) Faça uma rotina que receba por parâmetro dois números e retorne 1 se o primeiro número digitado for maior do que a subtração do maior número pelo menor, ou retorne 0, caso contrário;
#b) Faça uma rotina que receba por parâmetro três números e mostre-os em ordem decrescente;
#c) Faça uma rotina que receba por parâmetro um número e retorne o somatório de todos os números positivos menores do que ele.
#d) Faça uma rotina que receba um número de termos para mostrar a seguinte sequência de valores na ordem crescente 1 2 4 6 8 10 12...

.data
	menu: .asciiz "\nMenu de Opções:\n1. Verificar se o primeiro número é maior que a subtração.\n2. Ordenar três números em ordem decrescente.\n3. Somatório de números positivos menores que o número fornecido.\n4. Sequência crescente 1 2 4 6 8...\nDigite sua escolha: "
	op1: .asciiz "Digite o primeiro número: "
	op2: .asciiz "Digite o segundo número: "
	op3: .asciiz "Digite o terceiro número: "
	opN: .asciiz "Digite o valor de N: "
	resposta1: .asciiz "Resultado: "
	resposta2: .asciiz "Números em ordem decrescente: "
	resposta3: .asciiz "Somatório: "
	resposta4: .asciiz "Sequência: "
	space: .asciiz " "
	newline: .asciiz "\n"
	invalido: .asciiz "Opção inválida! Tente novamente.\n"

.text
main:
    	li $v0, 4	   # para imprimir string
    	la $a0, menu  #carrega a mensagem MENU
    	syscall # chamada para exibir o menu

    	li $v0, 5   # para ler um nº inteiro
    	syscall     # chamada para ler o inteiro inserido pelo usuario
    	add $t0, $zero, $v0  # armazena N em $t0 
    
    	#PARA ESSE PROGRAMA, ACHO VIAVEL USAR UMA ESTRUTURA PARECIDA COM O SWITCH/CASE DA LINGUAGEM C
    	# implementação da strutura switch/case
    	beq $t0, 1, case1      # se $t0 == 1, vai para o caso 1
    	beq $t0, 2, case2      # se $t0 == 2, vai para o caso 2
    	beq $t0, 3, case3      # se $t0 == 3, vai para o caso 3
    	beq $t0, 4, case4      # se $t0 == 4, vai para o caso 4
    	j default_case         # caso contrário, vai para o caso default

	# caso1: verificar se o 1º nº é maior que a subtração do maior nº pelo menor.
	# se sim, retorna 1. Se não, retorne 0
case1:
   	li $v0, 4
    	la $a0, op1 			# carrega a mensagem solicitando o 1º nº
    	syscall
    	li $v0, 5  				# lê um inteiro
    	syscall
    	add $t1, $zero, $v0  		# armazena o 1º nº 

    	li $v0, 4
    	la $a0, op2 			# carrega a mensagem solicitando o 2º nº
    	syscall
    	li $v0, 5
    	syscall
    	add $t2, $zero, $v0  		# armazena o 2º nº

    	slt $t5, $t1, $t2 			# define $t5 = 1 se $t1 < $t2
    	beq $t5, $zero, case1_maior 	# se $t1($t5)>= $t2, pula para case1_maior
    	add $t3, $zero, $t2			# maior = $t2
    	add $t4, $zero, $t1			# menor = $t1.
    	j case1_sub				# vai para a subtração

case1_maior:
    	add $t3, $zero, $t1			# maior = $t1
    	add $t4, $zero, $t2			# menos = $t2

case1_sub:
    	sub $t5, $t3, $t4			# subtração: maior - menor 
    	slt $t6, $t5, $t1			# define $t6 = 1 se $t1 > (maior - menor)

    	li $v0, 4
    	la $a0, resposta1			# carrega a mensagem do resultado
    	syscall
    	add $a0, $zero, $t6			# coloca o resultado da subtração em $a0
    	li $v0, 1
    	syscall				# chamada de serviço para imprimir $t6, resultado
    	j main				# volta para o menu principal


#caso 2: ordenar três nºs em ordem decrescente
case2:
    	li $v0, 4
    	la $a0, op1
    	syscall
    	li $v0, 5
    	syscall
    	add $t1, $zero, $v0

    	li $v0, 4
    	la $a0, op2
    	syscall
    	li $v0, 5
    	syscall
    	add $t2, $zero, $v0

    	li $v0, 4
    	la $a0, op3
    	syscall
    	li $v0, 5
    	syscall
    	add $t3, $zero, $v0

	# ORDENÇÃO DOS NUMEROS
	# passo1: utilizar comparações com a instrução slt para verificar se um número é menor que outro
	# passo 2: realizar a troca de valores entre os registradores para organizar os nºs em ordem decrescente
	slt $t5, $t1, $t2			# $t5 = 1 se $t1 < $t2: comparação entre o primeiro e o segundo número ($t1 e $t2)
    	beq $t5, $zero, case2_check23		# se $t1 >= $t2, pula para o próximo teste	
    	add $t4, $zero, $t1			# salva o valor de $t1 em um temporário ($t4).
    	add $t1, $zero, $t2			# atribui o valor de $t2 para $t1.
    	add $t2, $zero, $t4			# atribui o valor de $t4 (antigo $t1) para $t2.
	#caso $t1 seja menor que $t2, ocorre a troca:
	# O valor de $t1 é salvo em $t4
	# O valor de $t2 é copiado para $t1
	# O valor salvo em $t4 (antigo $t1) é copiado para $t2
	
	
case2_check23:
	# trabalha com $t2
    	slt $t5, $t2, $t3			# $t5 = 1 se $t2 < $t3
    	beq $t5, $zero, case2_print		#se $t2 >= $t3, pula para a impressão.
    	add $t4, $zero, $t2			# troca $t2 e $t3
    	add $t2, $zero, $t3
    	add $t3, $zero, $t4
    
    	slt $t5, $t1, $t2		  	# verifica novamente se $t1 < $t2.
    	beq $t5, $zero, case2_print		# se $t1 >= $t2, pula para a impressão
    	add $t4, $zero, $t1			# troca $t1 e $t2
    	add $t1, $zero, $t2
    	add $t2, $zero, $t4

case2_print:
	 # se tenho a certea de que $t1 >= $t2 >= $t3, imprimir na ordem $t1, $t2, $t3
    	li $v0, 4
    	la $a0, resposta2
    	syscall

    	add $a0, $zero, $t3
    	li $v0, 1
    	syscall
    	li $v0, 4
    	la $a0, space
    	syscall

    	add $a0, $zero, $t2
   	li $v0, 1
    	syscall
    	li $v0, 4
    	la $a0, space
    	syscall

    	add $a0, $zero, $t1
    	li $v0, 1
    	syscall
    	j main

# caso 3: Somatório de nºpositivos menores que o nº da entrada do usuario
case3:
    	li $v0, 4
    	la $a0, op1
    	syscall
    	li $v0, 5
    	syscall
    	add $t1, $zero, $v0

    	li $t2, 0	# inicializa o acumulador ($t2) com 0 - $t2 vai funcionar como um acumulador que armazenará o resultado do somatório.
    	li $t3, 1	# inicializa o contador ($t3) com 1 - $t3 é vai funcionar como um contador que representará os nºs positivos sucessivos a serem somados.

case3_loop:

	# loop que vai calcular o somatório 	
    	beq $t3, $t1, case3_result	#se $t3==$t1, o loop é encerrado e o programa salta para case3_result
    	add $t2, $t2, $t3		#sdiciona o valor atual do contador $t3 ao acumulador $t2
    	addi $t3, $t3, 1		#incrementa o contador $t3 em 1
    	j case3_loop			#volta para o início do loop para processar o próximo nº

case3_result:
	#para exibir o resultado do somatório
    	li $v0, 4
    	la $a0, resposta3
    	syscall

    	add $a0, $zero, $t2 	#o valor do somatório está em St2. Dai ele foi atribuído para $a0
    	li $v0, 1
    	syscall
    	j main			#retorna ao menu principal

#caso 4: Sequência 1, 2, 4, 6, ...
# 1 será SEMPRE o primeiro numero 
# o restante dos numeros aumentam de 2 em 2
case4:
    	li $v0, 4
    	la $a0, opN  	#imprime a msg que pede o valor de N ao usuario
    	syscall
    	li $v0, 5
    	syscall
    	add $t0, $zero, $v0 # armazena N em $t0

    	li $v0, 4
    	la $a0, resposta4 	# impressão da mensagem que precede a sequencia de numeros 
    	syscall

    	li $a0, 1  	# $a0 será o 1º termo da sequencia, ou seja, terá sempre o valor 1
    	li $v0, 1
    	syscall

    	li $t1, 2 		#  $t1 é inicializado com 2 e será o incremento usado para alternar os valores subsequentes na sequência
    	li $t2, 1		# contador que rastreia quantos nº já foram gerados

case4_loop:
	#loop começa verificando se o contador $t2 atingiu o nºde termos $t0 (N)
	beq $t2, $t0, main	# se $t2==$t0, o loop termina, e o programa retorna ao menu principal.
    	li $v0, 4
    	la $a0, space		# se $t2!=$t0 adiciona um espaço na tela para separar os numeros
    	syscall

   	add $a0, $zero, $t1	#atualiza $a0 para o próximo termo da sequência (armazenado em $t1).
    	li $v0, 1		#exibe $a0 como o próximo nºda sequência
    	syscall

    	addi $t1, $t1, 2	#incrementa $t1 em 2 para preparar o próximo nºda sequência
    	addi $t2, $t2, 1	#incrementa $t2 em 1 para atualizar o contador de termos
    	j case4_loop		#retorna ao início do loop para continuar gerando os termos

#caso default
# caso o usuario insira um nº diferente de 1,2,3 e 4
default_case:
    	li $v0, 4
    	la $a0, invalido        # informa opção inválida
    	syscall
    	j main			#retorna ao menu principal

# finaliza execução: sai do programa
sair:
    li $v0, 10
    syscall
