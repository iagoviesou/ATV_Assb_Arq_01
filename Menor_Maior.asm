.data
msg: .asciiz "Altura (cm): "
res1: .asciiz "Menor: "
res2: .asciiz "\nMaior: "

.text
main:

li $t0,15
li $s0,10000
li $s1,0

loop:
beqz $t0,fim

li $v0,4
la $a0,msg
syscall

li $v0,5
syscall
move $t1,$v0

blt $t1,$s0,novoMin
bgt $t1,$s1,novoMax
j cont

novoMin:
move $s0,$t1

novoMax:
move $s1,$t1

cont:
addi $t0,$t0,-1
j loop

fim:

li $v0,4
la $a0,res1
syscall
li $v0,1
move $a0,$s0
syscall

li $v0,4
la $a0,res2
syscall
li $v0,1
move $a0,$s1
syscall