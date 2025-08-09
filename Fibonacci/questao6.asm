.data
msg1: .asciiz "Entre com um numero: "
msg2: .asciiz "A serie de FIBONACCI: :"    
space: .asciiz " "   
final: .asciiz "\nOk"                 

.text
main:
    li $v0, 4
    la $a0, msg1
    syscall

    li $v0, 5
    syscall
    add $t0,$zero, $v0

    # inicializa os valores para a sequência de Fibonacci
    li $t1, 0           # F(0) = 0
    li $t2, 1           # F(1) = 1
    
    li $v0, 4
    la $a0, msg2
    syscall

    # condição para entrada zero
    beq $t0, $zero, end_program

    # exibe o primeiro termo da sequência
    li $v0, 1
    add $a0,$zero, $t2       # F(1) = 1
    syscall

    # gera e exibe os termos subsequentes
    subi $t0, $t0, 1    # decrementa o contador para o primeiro termo já exibido

fibonacci_loop:
    beq $t0, $zero, end_program   # sai do loop se $t0 == 0

    # exibe um espaço antes de cada termo, exceto o primeiro
    li $v0, 4
    la $a0, space
    syscall

    # calcula o próximo termo
    add $t3, $t1, $t2   	# F(n) = F(n-1) + F(n-2)
    add $t1, $zero, $t2       	# atualiza F(n-1)
    add $t2, $zero, $t3       	# atualiza F(n)

    # exibe o termo atual
    li $v0, 1
    add $a0, $zero, $t3
    syscall

    # decrementa o contador
    subi $t0, $t0, 1
    j fibonacci_loop

end_program:
    li $v0, 4
    la $a0, final
    #li $v0, 10
    syscall
