.data
msg:     .asciiz "Maior valor entre"   
msg2:    .asciiz "e"                  
msg3:    .asciiz "="                  
newline: .asciiz "\n"                

.text
.globl main

max:
    bgt $a0,$a1,ret_a    # Se $a0 > $a1, pula para ret_a
    move $v0,$a1         # Caso contrário, $v0 = $a1
    jr $ra               # Retorna para a função chamadora

ret_a:
    move $v0,$a0         # $v0 = $a0 (maior valor)
    jr $ra               # Retorna para a função chamadora


main:
    li $a0,35            # Primeiro número = 35
    li $a1,20            # Segundo número = 20

    move $t0,$a0         # Salva $a0 em $t0 (para imprimir depois)
    move $t1,$a1         # Salva $a1 em $t1
    jal max              # Chama função max
    move $t2,$v0         

    # printf "Maior valor entre"
    li $v0,4
    la $a0,msg
    syscall

    # printf primeiro número (%d)
    li $v0,1
    move $a0,$t0
    syscall

    # printf "e"
    li $v0,4
    la $a0,msg2
    syscall

    # printf segundo número (%d)
    li $v0,1
    move $a0,$t1
    syscall

    # printf "="
    li $v0,4
    la $a0,msg3
    syscall

    # printf resultado (%d)
    li $v0,1
    move $a0,$t2
    syscall

    # printf nova linha
    li $v0,4
    la $a0,newline
    syscall

    # encerra programa
    li $v0,10
    syscall
