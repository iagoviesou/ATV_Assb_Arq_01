.data
msg:  .asciiz "Digite numero: "
res1: .asciiz "\n[0-25]: "
res2: .asciiz "\n[26-50]: "
res3: .asciiz "\n[51-75]: "
res4: .asciiz "\n[76-100]: "

.text
main:


li $s0,0   
li $s1,0   
li $s2,0   
li $s3,0   

loop:
li $v0,4
la $a0,msg
syscall

li $v0,5
syscall
move $t0,$v0


bltz $t0,fim


blt $t0,0,loop
bgt $t0,100,loop


ble $t0,25,i1
ble $t0,50,i2
ble $t0,75,i3
j i4

i1:
addi $s0,$s0,1
j loop

i2:
addi $s1,$s1,1
j loop

i3:
addi $s2,$s2,1
j loop

i4:
addi $s3,$s3,1
j loop

# saída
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

li $v0,4
la $a0,res3
syscall
li $v0,1
move $a0,$s2
syscall

li $v0,4
la $a0,res4
syscall
li $v0,1
move $a0,$s3
syscall