.data
msg:      .asciiz "A multiplicacao dos elementos e: 
numeros:  .word 5,8,3,9,0                               
n:        .word 4                                       

.text
.globl main


multiplica_ate_n:
    li $t0, 1          # $t0 = resultado da multiplicação (inicializado em 1)
    li $t1, 0          # $t1 = índice do loop

loop:
    bge $t1, $a1, fim_loop   # Se índice >= n, termina loop
    sll $t2, $t1, 2          # $t2 = t1 * 4 (cada int ocupa 4 bytes)
    add $t3, $a0, $t2        # $t3 = endereço de numeros[t1]
    lw $t4, 0($t3)           # Carrega numeros[t1] em $t4
    mul $t0, $t0, $t4        # Multiplica resultado atual pelo elemento do vetor
    addi $t1, $t1, 1         # Incrementa índice
    j loop                    # Volta para o início do loop

fim_loop:
    move $v0, $t0            # Move resultado final para $v0
    jr $ra                    # Retorna para a função chamadora
    
main:
    la $a0, numeros           # Endereço base do vetor
    lw $a1, n                 # Número de elementos do vetor
    jal multiplica_ate_n      # Chama função multiplica_ate_n
    move $t0, $v0             # Salva resultado em $t0

    # printf "A multiplicacao dos elementos e: "
    li $v0, 4
    la $a0, msg
    syscall

    # printf resultado da multiplicação
    li $v0, 1
    move $a0, $t0
    syscall

    # Encerra programa
    li $v0, 10
    syscall
