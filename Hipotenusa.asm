.data
msgA: .asciiz "Cateto A: "
msgB: .asciiz "Cateto B: "
res:  .asciiz "Hipotenusa: "

.text
main:


li $v0,4
la $a0,msgA
syscall

li $v0,5
syscall
move $t0,$v0


li $v0,4
la $a0,msgB
syscall

li $v0,5
syscall
move $t1,$v0

mul $t2,$t0,$t0
mul $t3,$t1,$t1
add $t4,$t2,$t3   


li $t5,0         

loop:
mul $t6,$t5,$t5   
bgt $t6,$t4,fim  

addi $t5,$t5,1
j loop

fim:
addi $t5,$t5,-1   


li $v0,4
la $a0,res
syscall

li $v0,1
move $a0,$t5
syscall
