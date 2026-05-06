.data
msg1: .asciiz "Digite a largura: "
msg2: .asciiz "Digite o comprimento: "
res: .asciiz "Area: "

.text
main:
# largura
li $v0,4
la $a0,msg1
syscall

li $v0,5
syscall
move $t0,$v0

# comprimento
li $v0,4
la $a0,msg2
syscall

li $v0,5
syscall
move $t1,$v0

# area = largura * comprimento
mul $t2,$t0,$t1

li $v0,4
la $a0,res
syscall

li $v0,1
move $a0,$t2
syscall

li $v0,10
syscall