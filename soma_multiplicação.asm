.data
msgA: .asciiz "Valor A: "
msgB: .asciiz "Valor B: "
res:  .asciiz "Resultado (C): "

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


beq $t0,$t1,soma

mul $t2,$t0,$t1
j fim

soma:
add $t2,$t0,$t1

fim:
li $v0,4
la $a0,res
syscall

li $v0,1
move $a0,$t2
syscall