# Receber uma quantidade indefinida de números entre 0 e 100 até que seja informado um número negativo, e mostrar a quantidade de números em cada faixa

.data
     msg1: .asciiz "\nInsira um número: "
     msg2: .asciiz "\nInsira apenas  números entre 0 e 100!"
     msg3: .asciiz "\nNúmeros entre 0-25: "
     msg4: .asciiz "\nNúmeros entre 26-50: "
     msg5: .asciiz "\nNúmeros entre 51-75: "
     msg6: .asciiz "\nNúmeros entre 76-100: "
 
.text
  main:
     li $v0, 4
     la $a0, msg1
     syscall
     
     li $v0, 5
     syscall
     move $t0, $v0
     
     bgt $t0, 100, maior_100
     bltz $t0, fim
     blt $t0, 26, faixa1
     blt $t0, 51, faixa2
     blt $t0, 76, faixa3
     blt $t0, 101, faixa4
     
  maior_100: 
     li $v0, 4
     la $a0, msg2
     syscall
     j main
     
  faixa1:
     add $t1, $t1, 1
     j main
  faixa2:
     add $t2, $t2, 1
     j main
  
  faixa3:
     add $t3, $t3, 1
     j main
  
  faixa4:
     add $t4, $t4, 1
     j main
     
  fim:
     li $v0, 4
     la $a0, msg3
     syscall
     
     li $v0, 1
     move $a0, $t1
     syscall
     
      li $v0, 4
     la $a0, msg4
     syscall
     
     li $v0, 1
     move $a0, $t2
     syscall
     
      li $v0, 4
     la $a0, msg5
     syscall
     
     li $v0, 1
     move $a0, $t3
     syscall
     
      li $v0, 4
     la $a0, msg6
     syscall
     
     li $v0, 1
     move $a0, $t4
     syscall