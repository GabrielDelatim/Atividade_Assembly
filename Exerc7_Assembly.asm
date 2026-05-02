#Algoritmo que soma 5 no número inserido caso seja par, ou 8 caso seja impar

.data
     msg1: .asciiz "Insira o primeiro número: "
     msg2: .asciiz "Insira o segundo número: "
     msg3: .asciiz "Resultado: "
     
.text
  main:
     li $v0, 4
     la $a0 , msg1
     syscall
     
     li $v0, 5
     syscall
     move $t0, $v0
     
     add $t1, $t0,0
     li $t2, 2
     
     div $t1, $t2
     mfhi $t3
     
     li $v0, 4
     la $a0, msg3
     syscall
     
     mul $a0, $a0, 0
     
     beq $t3, $zero , se
     j senao
     
  se:
    add $t0, $t0 , 5
    li $v0, 1
    add $a0, $t0, 0
    syscall
    j fimse
    
  senao:
    add $t0, $t0, 8
    li $v0, 1
    add $a0, $t0, 0
    syscall
  
  fimse:
