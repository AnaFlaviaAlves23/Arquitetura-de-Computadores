.data
msg:     .asciiz "Diferenca positiva entre "  
msg2:    .asciiz " e "                        
msg3:    .asciiz " = "                       
newline: .asciiz "\n"                         
.text
.globl main


diferenca_pos:
    bgt $a0, $a1, a_maior   # Se $a0 > $a1, pula para a_maior
    sub $v0, $a1, $a0       # Caso contrário, $v0 = $a1 - $a0
    jr $ra                   # Retorna para a função chamadora

a_maior:
    sub $v0, $a0, $a1       # $v0 = $a0 - $a1
    jr $ra                   # Retorna para a função chamadora


main:
    li $a0, 80              # Primeiro número = 80
    li $a1, 50              # Segundo número = 50

    # Salvar valores originais para exibir depois
    move $t0, $a0
    move $t1, $a1

    # Chamar função diferenca_pos
    jal diferenca_pos
    move $t2, $v0           

    # printf "Diferenca positiva entre "
    li $v0, 4
    la $a0, msg
    syscall

    # printf valor de a
    li $v0, 1
    move $a0, $t0
    syscall

    # printf " e "
    li $v0, 4
    la $a0, msg2
    syscall

    # printf valor de b
    li $v0, 1
    move $a0, $t1
    syscall

    # printf " = "
    li $v0, 4
    la $a0, msg3
    syscall

    # printf resultado da diferença positiva
    li $v0, 1
    move $a0, $t2
    syscall

    # printf nova linha
    li $v0, 4
    la $a0, newline
    syscall

    # Encerrar programa
    li $v0, 10
    syscall
