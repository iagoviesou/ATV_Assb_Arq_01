.data
msg: .asciiz "Digite um numero: "
res: .asciiz "Resultado: "

.text
main:

li $v0,4
la $a0,msg
syscall

li $v0,5
syscall
move $t0,$v0

bgtz $t0,positivo

mul $t0,$t0,3
j fim

positivo:
mul $t0,$t0,2

fim:
li $v0,4
la $a0,res
syscall

li $v0,1
move $a0,$t0
syscall