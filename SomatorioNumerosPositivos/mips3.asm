#Faça um programa que receba por parâmetro um número e retorne o somatório de todos os números positivos menores do que ele.
.data
msg1: .asciiz "Digite um numero: "
msg2: .asciiz "Somatorio dos numeros positivos menores que a entrada: "
fim: .asciiz "\nFim do programa\n"

.text
	# Exibe a mensagem para o usuário digitar um número e o lê
	li $v0, 4             # (4) no registrador $v0 corresponde a uma chamada para imprimir uma string na saída padrão
	la $a0, msg1          # escreve a msg1 na tela
	syscall               # chamada de serviço
	li $v0, 5             # codigo fixo para ler inteiro
	syscall
    	# O valor 5 em $v0 indica a instrução de leitura de um número inteiro
	# Em outras palavras, o sistema entende que quando $v0 contém 5 e a instrução syscall é executada, ele deve:
	# Solicitar a entrada de um número inteiro do usuário.
	# Colocar o valor inserido pelo usuário no registrador $v0, onde pode ser usado ou armazenado posteriormente.
    	add $t1, $zero, $v0   # Armazena o valor digitado em $t1 para referência (número fornecido)
    	# $t1 = 0 + $v0(valor da entrada
    	# no final, estou guardando em $t1 o valor da entrada
    
    	# "variaveis auxiliares"
   	li $t2, 0             # $t2 é um registrador temporário que será usado para o somatório
    	li $t3, 1             # $t3 é um registrador temporário que será usado como contador para somar os valores menores que o número da entrada

loop:
    	beq $t3, $t1, mostrar_resultado # leia-se: se $t3 == $t1, termina o loop e mostra o resultado
   	# pq termina o loop? pq $t3==$t1 significa que todos os números menores que $t1 já foram somados em $t2 
   	# mas, se $t3 for menor que $t1, o loop continua
    	add $t2, $t2, $t3               # soma $t3 ao acumulador $t2  >> $t2 = $t2 + $t3
    	li $t4, 1                       # atribui o valor 1 no registrador $t4
    	add $t3, $t3, $t4               # incrementa o contador para o próximo número menor que $t1 (como se fosse i +++ da linguagem C)
    	j loop                          #desvia a execução de volta para o início do loop
    
mostrar_resultado:
    	li $v0, 4             # (4) no registrador $v0 corresponde a uma chamada para imprimir uma string na saída padrão
    	la $a0, msg2          # carregue o ENDEREÇO da msg2 no registrador $a0???
    	syscall               # chamada de serviço para imprimir a string
    	add $a0, $zero, $t2   # coloca o valor de $t2 em $a0 pois $t2 guarda o resultado do somatório
    	li $v0, 1             # codigo fixo para imprimir inteiro
    	syscall               # chamada de serviço para imprimir o valor armazenado em $a0

exit: #SAI DO PROGRAMA
	li $v0, 4             # Configura $v0 para impressão de string
   	la $a0, fim
    	syscall  
    	
#BEQ: registrador1, registrador2, L1
# beq significa "branch if equal" – desviar se for igual
# essa instrução força um desvio p/ o comando com o LABEL (nome de desvio) se o valor no registrador 1 for igual ao valor no registrador 2
# é uma instrução de comparação 
# atua como a condição de término do loop 
