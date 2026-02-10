.data
msg:     .asciiz "Quantidade de numeros pares = "  
numeros: .word 2,5,8                                 
n:       .word 3                                     

.text
.globl main


conta_pares:
    li $t0, 0          # $t0 = contador de pares = 0
    li $t1, 0          # $t1 = índice do loop = 0

loop:
    bge $t1, $a1, fim_loop   # Se índice >= n, termina loop
    sll $t2, $t1, 2          # $t2 = t1 * 4 (cada int ocupa 4 bytes)
    add $t3, $a0, $t2        # $t3 = endereço de numeros[t1]
    lw $t4, 0($t3)           # Carrega numeros[t1] em $t4
    andi $t5, $t4, 1         # Testa se o número é ímpar ($t5 = t4 & 1)
    bne $t5, $zero, nao_par  # Se $t5 != 0, pula para nao_par (número ímpar)
    addi $t0, $t0, 1         # Se par, incrementa contador

nao_par:
    addi $t1, $t1, 1         # Incrementa índice
    j loop                    # Volta para o início do loop

fim_loop:
    move $v0, $t0            # Move contador de pares para $v0
    jr $ra                    # Retorna para a função chamadora

main:
    la $a0, numeros           # Endereço base do vetor
    lw $a1, n                 # Número de elementos do vetor
    jal conta_pares           # Chama função conta_pares
    move $t0, $v0             # Salva resultado em $t0

    # printf "Quantidade de numeros pares = "
    li $v0, 4
    la $a0, msg
    syscall

    # printf quantidade de pares
    li $v0, 1
    move $a0, $t0
    syscall

    # Encerra programa
    li $v0, 10
    syscall
