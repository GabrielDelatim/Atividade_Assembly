#Receber altura em centímetros de 15 pessoas e mostrar a maior e menor altura

.data
     msg1: .asciiz "\nInsira a altura da pessoa em centímetros: "
     msg2: .asciiz "\nMaior altura: "
     msg3: .asciiz "\nMenor altura: "
     
.text
  main:
     li $t3, 0
     
     li $v0, 4
     la $a0, msg1
     syscall
     
     li $v0, 5
     syscall
     move $t0, $v0
     move $t1, $t0
     move $t2, $t0
     
  input:  
     add $t3, $t3,1
     bgt $t3, 14, fim
     
     li $v0, 4
     la $a0, msg1
     syscall
     
     li $v0, 5
     syscall
     move $t0, $v0
     
     bgt $t0, $t1, maior
     blt $t0, $t2, menor
     j input
     
  maior:
     move $t1, $t0
     j input
  menor:
     move $t2, $t0
     j input
     
  fim:
     li $v0, 4
     la $a0, msg2
     syscall
     
     li $v0, 1
     move $a0, $t1
     syscall
     
     li $v0, 4
     la $a0, msg3
     syscall
     
     li $v0, 1
     move $a0, $t2
     syscall