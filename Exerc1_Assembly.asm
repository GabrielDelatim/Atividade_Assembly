#ler as dimensões de um terreno retangular e exibir a área

.data
     msg1: .asciiz "\n Insira o comprimento do terreno:"
     msg2: .asciiz "\n Insita a largura do terreno:"
  
.text
  main:
     li $v0, 4
     la $a0, msg1
     syscall
     
     li $v0, 5
     syscall
     add $t0, $v0,0
     
     li $v0, 4
     la $a0, msg2
     syscall
     
     li $v0, 5
     syscall
     add $t1, $v0,0
     
     mul $t2, $t1,$t0
     
     li $v0,1
     add $a0, $t2,0
     syscall
