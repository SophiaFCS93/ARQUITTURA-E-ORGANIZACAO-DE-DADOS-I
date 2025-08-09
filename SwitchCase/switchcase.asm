# Faça um programa que receba o valor de k informado pelo usuário, em seguida, execute a operação adequada com base no switch-case a seguir
# e imprima na tela o resultado armazenado em f. Caso o usuário informe um valor inválido, o programa deve mostrar uma mensagem de erro 
# e retornar ao início solicitando a digitação de outro número. Os valores de g, h, i, j devem ser valores constantes (quaisquer valores definidos
#  pelo programador). Dica: use sucessivas somas e subtrações para realizar as operações de multiplicação e divisão.

.data
# MENSAGENS NECESSÁRIAS PARA O PROGRAMA
msg_invalida: .asciiz "Opcao invalida\n"  # Mensagem para valor invalido
msg1: .asciiz "Digite o valor de k (0, 1, 2 ou 3): "
msg2: .asciiz "Resultado de f: "

.text
programa_principal:
# coloquei o programa principal como um label para voltar para ele 
# se eu colocar jr $ra funciona? NÂO SEI
    	# imprime mensagem de solicitação
    	li $v0, 4
    	la $a0, msg1
   	syscall
    	# recebe valor de k inserido pelo usuario
    	# como está especificado na mensagem, o valor de k deve estar entre 0 e 3
    	li $v0, 5
    	syscall
    	add $t0, $zero, $v0  # armazena o valor de k em $t0

    	# carrega valores constantes g, h, i, j - usando add faço um carregamento imediato, que é o que quero
    	addi $t1, $zero, 10      # g em $t1
    	addi $t2, $zero, 5       # h em $t2
    	addi $t3, $zero, 8       # i em $t3
    	addi $t4, $zero, 4       # j em $t4

    	# início do switch-case
    	# compara k e executa a instrução adequada
    	# como?compara o valor armazenado em $t0(k) com as constantes (0,1,2,3) e executa um bloco específico de código dependendo de k
    	# se k não for 0, 1, 2, ou 3, ele salta para default_case, que trata o caso de uma entrada inválida
    	li $t9, 0      			# carrega 0 em $t9 para comparações
    	beq $t0, $t9, case_0		# se $t0 for igual a $t9, o programa pula para case_0. Isso significa que k == 0
    	li $t9, 1
   	beq $t0, $t9, case_1		# se $t0 for igual a $t9, o programa pula para case_1. Isso significa que k == 1
    	li $t9, 2
    	beq $t0, $t9, case_2		# se $t0 for igual a $t9, o programa pula para case_2. Isso significa que k == 2
    	li $t9, 3
    	beq $t0, $t9, case_3		# se $t0 for igual a $t9, o programa pula para case_3. Isso significa que k == 3
    	j default_case			# se a entrada nao for nenhum caso, vai para default_case que imprime uma mensagem de erro

case_0: 
    	# f = g + (i * j) sem usar a instrução de multiplicação
    	# usa-se somar repetidas
    	add $t5, $zero, $zero   # $t5 para acumular i * j: carrega $t5 com 0. $t5 acumulará o valor de i * j através de somas sucessivas
   	add $t6, $zero, $t3     # $t6 = i: copia o valor de i para $t6, que será usado como contador para a multiplicação.
loop_multiplicacao:
    	slti $t9, $t6, 1        # verifica se $t6 (i) é <= 0, menor que 1. se $t6 for zero ou negativo, $t9 será 1; caso contrário, $t9 será 0
    	bne $t9, $zero, fim_multiplicacao #se $t9 for diferente de zero, o programa salta para case_0_done, termina o loop
    	add $t5, $t5, $t4       # soma j a cada iteração
    	addi $t6, $t6, -1       # decrementa i
    	j loop_multiplicacao
fim_multiplicacao:
    	add $t7, $t1, $t5       # f = g + (i * j) ------ $t7 representa F, e ele é quem recebe a soma
    	j imprimir_resultado		# vai para o label que imprime o valor de F

case_1:
    	# f = i + g + h
    	add $t7, $t3, $t1       # f = i + g
    	add $t7, $t7, $t2       # f = f + h
    	j imprimir_resultado


case_2:
    	# f = j + (g - h)
   	sub $t5, $t1, $t2       # $t5 = g - h
    	add $t7, $t4, $t5       # f = j + (g - h)
    	j imprimir_resultado


case_3:
    	# f = (i + g) / (j + h)
    	# realiza a operação de divisão sem utilizar a instrução de divisão
    	add $t5, $t3, $t1       # $t5 = i + g ---------- $t5 representa o dividendo
    	add $t6, $t4, $t2       # $t6 = j + h ---------- $t6 será o divisor
    	add $t7, $zero, $zero   # carrega o quociente (f) com valor zero em $t7
    	add $t8, $zero, $t5     # $t8 = dividendo:copia o valor do dividendo $t5 para $t8
case_3_div_loop:
    	slt $t9, $t8, $t6       # Verifica se $t8 < $t6
    	# verifica se o valor em $t8 (atual valor do dividendo restante) é menor que $t6 (o divisor).
    	# se $t8 for menor que $t6, $t9 será 1; caso contrário, será 0
    	bne $t9, $zero, fim_divisao # se $t9 for diferente de zero (indicando que $t8 é menor que $t6), o loop termina
    	sub $t8, $t8, $t6       # subtrai divisor de dividendo atual
    	addi $t7, $t7, 1        # incrementa o quociente $t7 em 1 cada vez que o divisor é subtraído do dividendo
    	j case_3_div_loop
    	# quando o loop termina, o valor do quociente (resultado da divisão) estará em $t7
fim_divisao:
	# imprimir_resultado
    	j imprimir_resultado


default_case:
    	# imprime mensagem de erro no caso de uma entrada inválida
    	li $v0, 4
    	la $a0, msg_invalida
    	syscall
    	j programa_principal                  # volta ao início do programa

imprimir_resultado:
    	# imprime o resultado de f para os 4 casos
    	li $v0, 4
    	la $a0, msg2
    	syscall
    	li $v0, 1
    	add $a0, $zero, $t7     # coloca o valor de f em $a0
    	syscall

	#bBLOCO DE SAIDA DO PROGRMA
    	# Termina o programa
    	li $v0, 10
    	syscall         