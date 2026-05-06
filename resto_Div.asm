.data
msgA: .asciiz "Numero A: "
msgB: .asciiz "Numero B: "
res:  .asciiz "Resto: "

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

bge $t0,$t1,ok
move $t2,$t0
move $t0,$t1
move $t1,$t2

ok:
div $t0,$t1
mflo $t2
mul $t3,$t2,$t1
sub $t4,$t0,$t3

li $v0,4
la $a0,res
syscall

li $v0,1
move $a0,$t4
syscall