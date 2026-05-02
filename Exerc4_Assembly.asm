#Calculo de área de trapézio

.data
    ms_base_m: .asciiz "\nInsira o tamanho da base menor:  "
    ms_base_M: .asciiz "\nInsira o tamanho da base maior:  "
    ms_alt: .asciiz "\nInsira a altura:  "
    ms_area: .asciiz "\nArea do trapezio: "
    
.text
  main:
    
    #Entrada base menor
    li $v0, 4
    la $a0, ms_base_m
    syscall
    
    li $v0,5
    syscall
    move $t0, $v0 # t0 = base menor
    
      #Entrada base maior
    li $v0, 4
    la $a0, ms_base_m
    syscall
    
    li $v0,5
    syscall
    move $t1, $v0 # t1 = base maior
    
      #Entrada altura
    li $v0, 4
    la $a0, ms_base_m
    syscall
    
    li $v0,5
    syscall
    move $t2, $v0 # t2 = altura
    
    #Calculo da área
    
    add $t0, $t0, $t1 # soma das bases
    mul $t0, $t0, $t2 # multiplicar pela altura
    div $t0, $t0, 2 # dividir resultado por 2
    
    #Saída da área
    
    li $v0, 4
    la $a0, ms_area
    syscall
    
    li $v0, 1
    move $a0, $t0
    syscall
    
    