#Exibir resto da divisão sem uso de operação REM , com verificação de maior e menor

.data
     msg1: .asciiz "\nInsira o primeiro número: "
     msg2: .asciiz "\nInsira o segundo número: "
     msg3: .asciiz "\nResto da divisão: "
     
.text
  main: 
     
     li $v0, 4
     la $a0, msg1
     syscall
     
     li $v0, 5
     syscall
     move $t0, $v0
     
     li $v0, 4
     la $a0, msg2
     syscall
     
     li $v0, 5
     syscall
     move $t1, $v0
     
     bgt $t0,$t1, se
     j senao
     
  se:
     move $t3, $t0
     move $t2, $t1
     j fimse
  senao:
     move $t3, $t1
     move $t2, $t0
  fimse:
  
     div $t4, $t3, $t2
     mul $t5, $t4, $t2
     sub $t4, $t3, $t5
     
     li $v0, 4
     la $a0, msg3
     syscall
     
     li $v0, 1
     move $a0, $t4
     syscall
     
