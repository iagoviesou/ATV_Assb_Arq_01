.data
msgB: .asciiz "Base maior: "
msgb: .asciiz "Base menor: "
msgh: .asciiz "Altura: "
res:  .asciiz "Area: "

.text
main:

li $v0,4
la $a0,msgB
syscall

li $v0,5
syscall
move $t0,$v0   

li $v0,4
la $a0,msgb
syscall

li $v0,5
syscall
move $t1,$v0   

li $v0,4
la $a0,msgh
syscall

li $v0,5
syscall
move $t2,$v0   

add $t3,$t0,$t1
mul $t3,$t3,$t2

div $t3,$t3,2   

li $v0,4
la $a0,res
syscall

li $v0,1
move $a0,$t3
syscall
