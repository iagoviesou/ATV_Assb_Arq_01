.data
msgH: .asciiz "Horas normais: "
msgE: .asciiz "Horas extras: "
msgD: .asciiz "Desconto: "
resB: .asciiz "Bruto: "
resL: .asciiz "\nLiquido: "

.text
main:
li $v0,4
la $a0,msgH
syscall
li $v0,5
syscall
move $t0,$v0

li $v0,4
la $a0,msgE
syscall
li $v0,5
syscall
move $t1,$v0

li $v0,4
la $a0,msgD
syscall
li $v0,5
syscall
move $t2,$v0

mul $t0,$t0,10
mul $t1,$t1,15
add $t3,$t0,$t1  

sub $t4,$t3,$t2  

li $v0,4
la $a0,resB
syscall
li $v0,1
move $a0,$t3
syscall

li $v0,4
la $a0,resL
syscall
li $v0,1
move $a0,$t4
syscall

li $v0,10
syscall