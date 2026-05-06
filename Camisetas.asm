.data
msgP: .asciiz "Quantidade pequenas: "
msgM: .asciiz "Quantidade medias: "
msgG: .asciiz "Quantidade grandes: "
res: .asciiz "Valor total arrecadado: "

.text
main:

# pequenas
li $v0,4
la $a0,msgP
syscall
li $v0,5
syscall
move $t0,$v0

# medias
li $v0,4
la $a0,msgM
syscall
li $v0,5
syscall
move $t1,$v0

# grandes
li $v0,4
la $a0,msgG
syscall
li $v0,5
syscall
move $t2,$v0

# cálculo
mul $t0,$t0,10
mul $t1,$t1,12
mul $t2,$t2,15

add $t3,$t0,$t1
add $t3,$t3,$t2

li $v0,4
la $a0,res
syscall

li $v0,1
move $a0,$t3
syscall

li $v0,10
syscall