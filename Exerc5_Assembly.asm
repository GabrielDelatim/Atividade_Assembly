#calculo da hipotenusa, apenas com inteiros

.data
    msg1: .asciiz "Insira o valor do primeiro cateto: "
    msg2: .asciiz "Insira o valor do segundo cateto: "
    saida: .asciiz "O valor da hipotenusa ao quadrado é: "
    
.text
  main:
    #Entrada primeiro cateto
    li $v0, 4
    la $a0, msg1
    syscall
    
    li $v0, 5
    syscall
    move $t0, $v0
    
    #Entrada segundo cateto
    li $v0, 4
    la $a0, msg2
    syscall
    
    li $v0, 5
    syscall
    move $t1, $v0
    
    #Calculo de a²+b²=c²
    
    mul $t0, $t0, $t0 # a²
    mul $t1, $t1, $t1 #b²
    add $t2, $t0, $t1 # a²+b³=c² / t0+t1=t2
    
    #Saída hipotenusa ao quadrado
    
    li $v0 ,4
    la $a0, saida
    syscall
    
    li $v0 , 1
    move $a0, $t2
    syscall 
       