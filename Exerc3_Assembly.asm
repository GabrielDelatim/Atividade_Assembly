.data
     ms_hora_trab: .asciiz "\nInsira a quantidade de horas trabalhadas:"
     ms_hora_extr: .asciiz "\nInsira a quantidade de horas extras:"
     ms_desc: .asciiz "\nInsira o valor dos descontos:"
     ms_sal_brt: .asciiz "\nSalário bruto: "
     ms_sal_liq: .asciiz "\nSalário líquido: "
     
.text
  main:
     #entrada hora trabalhada
     li $v0, 4
     la $a0, ms_hora_trab
     syscall
     
     li $v0,5
     syscall
     mul $t0, $v0, 10
     #entrada hora extra
     li $v0, 4
     la $a0, ms_hora_extr
     syscall
     
     li $v0,5
     syscall
     mul $t1, $v0, 15
     #entrada valor desconto
      li $v0, 4
     la $a0, ms_desc
     syscall
     
     li $v0,5
     syscall
     mul $t2, $v0, 0
     
     #Calculo salário bruto
     add $t3, $t0, $t1
     
     #Calculo salário líquido
     sub $t4, $t3, $2
     
     #Saída salário bruto
     li $v0,4
     la $a0, ms_sal_brt
     syscall
     
     li $v0,1
     move $a0, $t3
     syscall
      
     #Saída salário líquido
     li $v0,4
     la $a0, ms_sal_liq
     syscall
     
     li $v0,1
     move $a0, $t4
     syscall
     