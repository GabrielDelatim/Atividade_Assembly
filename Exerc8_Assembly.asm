#Encontrar o dobro de um número caso ele seja positivo e o seu triplo caso seja negativo, imprimindo o resultado. 

.data 
     msg1: .asciiz "Insira um número: "
     msg2: .asciiz "Resultado: "
     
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
     
     bgtz $t0, se
     j senao
     
   se: 
     mul $t0, $t0, 2
     
     li $v0, 1
     move $a0,$t0
     syscall
     j fimse
   
   senao:
     mul $t0, $t0, 3
     
     li $v0, 1
     move $a0,$t0
     syscall
   
   fimse: 
    
        
