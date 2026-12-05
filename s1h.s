	.data
cadena:	.byte	-1, -1, -1, -1, -1, -1
vec:	.word	5, 6, 8, 9, 1

	.text
	.globl main
main:
	li $s0, 0

while: 	
	li $t0,5
	bge $s0, $t0, fi
	
	# cadena[i]=vec[4-i] + '0';
	la $t1, cadena
	la $t2, vec
	addiu $t2, $t2, 16
	sll $t3, $s0, 2
	subu $t2, $t2, $t3 # $t2 = &vec[4-i]
	lw $t3, 0($t2)
	addiu $t3, $t3, 48 # $t3 = vec[4-i] + '0'
	addu $t2, $t1, $s0
	sb $t3, 0($t2)
	
	
	addiu $s0, $s0, 1
	b while
	
fi:	
	# cadena[5]=0;
	la $t1, cadena
	sb $zero, 5($t1)
	
	li $v0, 4
	la $a0, cadena
	syscall
	
	jr $ra