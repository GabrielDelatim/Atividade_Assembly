.data
     msg1: .asciiz "\nInsira o primeiro número: "
     msg2: .asciiz "\nInsira o segundo número: "
     msg3: .asciiz "\nResultado: "
     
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
     
     li $v0, 4
     la $a0, msg3
     syscall
     
     beq $t0,$t1, se
     j senao
     
  se:
     add $t2, $t1, $t0
     li $v0, 1
     move $a0, $t2
     syscall    
     j fimse
  
  senao:
     mul $t2, $t1, $t0
     li $v0, 1
     move $a0, $t2
     syscall    
  
  fimse:
     
     
     