#divisão de dois números inteiros, com verificação do segundo diferente de zero

.data
   msg1: .asciiz "\nInsira o divisor: "
   msg2: .asciiz "\nInsira o dividendo, diferente de zero: "
   msg3: .asciiz "\nResultado: "
  
.text
  main:
  
   #Inserir dividendo
  verif:
    li $v0, 4
    la $a0, msg2
    syscall
    
    li $v0, 5
    syscall
    move $t1, $v0
    
    beqz $t1, verif
  
    #Inserir divisor
    li $v0, 4
    la $a0, msg1
    syscall
    
    li $v0, 5
    syscall
    move $t0, $v0
    
    div $t2, $t1,$t0
    
    li $v0 , 1
    move $a0, $t2
    syscall
    
    
    
      