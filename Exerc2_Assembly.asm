.data
     msg1: .asciiz "\n Insira a quantidade de camisas tamanho pequeno:"
     msg2: .asciiz "\n Insira a quantidade de camisas tamanho médio:"
     msg3: .asciiz "\n Insira a quantidade de camisas tamanho grande:"
.text
  main:
     li $v0, 4
     la $a0, msg1
     syscall
     
     li $v0, 5
     syscall
     mul $t0, $v0, 10
     
     li $v0, 4
     la $a0, msg2
     syscall
     
     li $v0, 5
     syscall
     mul $t1, $v0, 12
     
     li $v0, 4
     la $a0, msg3
     syscall
     
     li $v0, 5
     syscall
     mul $t2, $v0, 15
     
     add $t3, $t0,$t1
     add $t3, $t3, $t2
     
     li $v0, 1
     add $a0, $t3,0
     syscall
     
     
     
     