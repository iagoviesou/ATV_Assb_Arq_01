.data
msgA: .asciiz "Primeiro numero: "
msgB: .asciiz "Segundo numero (nao pode ser 0): "
res:  .asciiz "Resultado da divisao: "

.text
main:

li $v0,4
la $a0,msgA
syscall
li $v0,5
syscall
move $t0,$v0

lerB:
li $v0,4
la $a0,msgB
syscall
li $v0,5
syscall
move $t1,$v0

beq $t1,$zero,lerB

div $t0,$t1
mflo $t2

li $v0,4
la $a0,res
syscall

li $v0,1
move $a0,$t2
syscall