# Faça um programa que receba 3 números, armazene-os na ordem de leitura em um vetor V nas posições 0, 1 e 2, 
# troque o valor de V[0] com V[2] 
# imprima o novo valor de V[2] na tela (não é para usar estruturas de loop). 

.data
msg1: .asciiz "Digite um numero: "    # ---------------------------- vai receber 3 numeros, entao repetir isso 3x
msg2: .asciiz "Novo valor de V[2]: "  # ----------------------------  após a troca de v[0] com v[2]
vetor: .word 0:2                      # espaço para armazenar os três números (3 palavras de 4 bytes cada dentro do vetor)
# Declaração de vetor e armazenamento de dados em memória: após a diretiva .data, use o tipo de variável “.word” para declarar um vetor
#exemplo: o listA: .word 0:9, especifica um vetor de 10 palavras nomeado como listA (label)
# como nesse caso sabemos que vamos receber apenas 3 numeros, podemos fixar o tamanho do vetor

.text
#BLOCO DO 1º NUMERO    
li $v0, 4             # ----------------------------------------------- comando fixo para imprimir texto
#esse valor específico (4) no registrador $v0 corresponde a uma chamada para imprimir uma string na saída padrão
la $a0, msg1          # ----------------------------------------------- escreve a msg1 na tela para o primeiro numero
syscall               # -----------------------------------------------  chamada de serviço
li $v0, 5             # ------------------------------------------------- codigo fixo para ler inteiro
# O valor 5 em $v0 indica a instrução de leitura de um número inteiro
# Em outras palavras, o sistema entende que quando $v0 contém 5 e a instrução syscall é executada, ele deve:
#Solicitar a entrada de um número inteiro do usuário.
#Colocar o valor inserido pelo usuário no registrador $v0, onde pode ser usado ou armazenado posteriormente.
syscall               # -----------------------------------------------  chamada de serviço
la $s0, vetor         # ----------------------------------------------- carrega o endereço de memória de vetor no registrador $s0.
#A instrução la (load address) é usada para armazenar o endereço de uma variável, constante, ou posição na memória (como vetor) em um registrador
sw $v0, 0($s0)        # ------------------------------------------------ armazenao primeiro numero no vetor[0]
# significa que estamos armazenando o valor que está no registrador $v0 na posição de memória apontada por $s0, com um deslocamento de 0 bytes.

#BLOCO DO 2º NUMERO
li $v0, 4
la $a0, msg1
syscall
li $v0, 5
syscall
sw $v0, 4($s0)       # ----------------------------------------- armazena em vetor[1] - vetor +4 acessa a segunda posição do vetor
## significa que estamos armazenando o valor que está no registrador $v0 na posição de memória apontada por $s0, com um deslocamento de 4 bytes.

#BLOCO DO 3º NUMERO
li $v0, 4
la $a0, msg1
syscall
li $v0, 5
syscall
sw $v0, 8($s0)        #----------------------------------------- armazena em vetor[2] - vetor +8 acessa a terceira posição do vetor
## significa que estamos armazenando o valor que está no registrador $v0 na posição de memória apontada por $s0, com um deslocamento de 8 bytes.

#BLOCO DE TROCA E IMPRESSÃO DO NOVO VALOR DE V[2] NA TELA
#Troca de V[0] com V[2] usando apenas load e store . ATENÇÃO:: (não é para usar estruturas de loop). 
#LW copia dados da memoria para um registrador
#SW armazena a palavra. è instrução complementar do load.
lw $t0, 0($s0)     # -------------------- carrega vetor[0] em $t0 ------------------ $t0 contendo o valor de V[0]
lw $t1, 8($s0)     # -------------------- carrega vetor[2] em $t1 ------------------ $t1 contendo o valor de V[2]
sw $t0, 8($s0)     # -------------------- coloca o valor de vetor[0] em vetor[2] --- o valor original de V[0] é colocado na posição de V[2]
sw $t1, 0($s0)     # -------------------- coloca o valor de vetor[2] em vetor[0] --- o valor original de V[2] é colocado na posição de V[0]

# Imprime o novo valor de V[2]
li $v0, 4            # ----------------------------------------- ´código fixo para imprimir texto
la $a0, msg2         # ----------------------------------------- escreve a msg2 na tela: carrega a mensagem "Novo valor de V[2]: "
syscall
lw $a0, 8($s0)       # ----------------------------------------- carrega o novo valor de V[2] em $a0: carrega o novo valor de V[2] para imprimir
li $v0, 1            # ----------------------------------------- codigo fixo para imprimir inteiro
syscall

#BLOCO DE SAIDA DO PROGRAMA
li $v0, 10            # ------------------------------------------ syscall para sair
syscall
