.data
msg:    .asciiz "Valor absoluto de ="   
e:      .asciiz "e"                     
quebra: .asciiz "\n"                    

.text
.globl main

absoluto:
    bltz $a0, negativo    # Se $a0 < 0, pula para 'negativo'
    move $v0,$a0          # Caso contrário, $v0 = $a0 (positivo)
    jr $ra                # Retorna para a função chamadora

negativo:
    sub $v0,$zero,$a0     # $v0 = 0 - $a0 → transforma negativo em positivo
    jr $ra                # Retorna para a função chamadora

main:
    # Teste com a = -50
    li $t0,-50            # Coloca -50 em $t0
    move $a0,$t0          # Prepara argumento da função absoluto
    jal absoluto          # Chama função absoluto
    move $t1,$v0          # Guarda o resultado em $t1

    # printf "Valor absoluto de ="
    li $v0,4
    la $a0,msg
    syscall

    # printf a (valor original)
    li $v0,1
    move $a0, $t0
    syscall

    # printf "e"
    li $v0,4
    la $a0,e
    syscall

    # printf absoluto
    li $v0,1
    move $a0,$t1
    syscall

    # quebra de linha
    li $v0,4
    la $a0,quebra
    syscall

    # Teste com b = 10
    li $t2,10             # Coloca 10 em $t2
    move $a0,$t2          # Prepara argumento da função absoluto
    jal absoluto          # Chama função absoluto
    move $t3,$v0          

    # printf "Valor absoluto de ="
    li $v0,4
    la $a0,msg
    syscall

    # printf b (valor original)
    li $v0,1
    move $a0,$t2
    syscall

    # printf "e"
    li $v0,4
    la $a0,e
    syscall

    # printf absoluto
    li $v0,1
    move $a0,$t3
    syscall

    # quebra de linha
    li $v0,4
    la $a0,quebra
    syscall

    # encerra programa
    li $v0,10
    syscall
