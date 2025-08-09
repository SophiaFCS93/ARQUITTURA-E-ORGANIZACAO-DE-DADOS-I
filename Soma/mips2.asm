#Faça um programa que receba dois números, calcule a soma entre os dois e mostre na tela o resultado.

.data
msg1: .asciiz "Digite um numero:"
msg2: .asciiz "Digite um numero:"
msg3: .asciiz "Soma:"
.text
#BLOCO 1
li $v0, 4 # para imprimir texto
la $a0, msg1 # escreve a msg na tela para o primeiro numero
syscall # chamada de serviço
li $v0, 5 # lê o primeiro  inteiro
syscall
add $t0, $v0, $zero # armazena o primeiro inteiro em $t0

#BLOCO 2 
li $v0, 4
la $a0, msg2 # escveve a msg na tela a seg msg
syscall
li $v0,5 #lê o segundo inteiro
syscall
add $t1, $v0, $zero # soma o numero lido com o primeiro numero em $t0 e guarda em $t2
add $t2, $t0, $t1
li $v0, 4 # para imprimir texto
la $a0, msg3 #escreve a msg na tela
syscall
li $v0,1 # para imprimir inteiro
add $a0, $t2, $zero
syscall

#BLOCO 3
li $v0, 10 #SAIR, FINALIZAR A EXECUÇÃO
syscall