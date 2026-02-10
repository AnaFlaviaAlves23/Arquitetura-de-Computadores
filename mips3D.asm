.data
msg_true:  .asciiz "O primeiro elemento e maior que 10\n"    
msg_false: .asciiz "O primeiro elemento nao e maior que 10\n" 
numeros_mem: .space 16                                       

.text
.globl main


valida_primeiro:
    lw $t0, 0($a0)       # Carrega o primeiro elemento do vetor em $t0
    li $t1, 10            # Carrega o valor 10 em $t1
    ble $t0, $t1, menor_igual  # Se $t0 <= 10, vai para menor_igual
    li $v0, 1             # Caso contrário, $v0 = 1 (primeiro elemento > 10)
    jr $ra                # Retorna para a função chamadora

menor_igual:
    li $v0, 0             # $v0 = 0 (primeiro elemento <= 10)
    jr $ra                # Retorna para a função chamadora


main:
    # Inicializando valores do vetor
    li $t0, 34
    li $t1, 6
    li $t2, 23
    li $t3, 68

    la $s0, numeros_mem   # Carrega endereço do vetor na memória
    sw $t0, 0($s0)        # numeros_mem[0] = 34
    sw $t1, 4($s0)        # numeros_mem[1] = 6
    sw $t2, 8($s0)        # numeros_mem[2] = 23
    sw $t3, 12($s0)       # numeros_mem[3] = 68

    # Chamar função valida_primeiro
    move $a0, $s0         # Passa endereço do vetor em $a0
    jal valida_primeiro    # Chama função

    # Verifica resultado retornado em $v0
    beq $v0, $zero, imprime_false  # Se $v0 == 0, primeiro elemento <= 10

imprime_true:
    li $v0, 4             # Serviço 4: imprimir string
    la $a0, msg_true       # Endereço da mensagem verdadeira
    syscall
    j fim                  # Pula para fim

imprime_false:
    li $v0, 4             # Serviço 4: imprimir string
    la $a0, msg_false      # Endereço da mensagem falsa
    syscall

fim:
    li $v0, 10            # Serviço 10: encerrar programa
    syscall
