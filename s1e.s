	.data
A:	.word	3, 5, 7
puntero:.word	0

	.text
	.globl main
main:
	# puntero = &A[2];	
	la $t0, A
	la $t1, puntero
	addiu $t2, $t0, 8
	sw $t2, 0($t1)
	
	
	# temp = *puntero + 2;
	lw $t2, 0($t1) # $t2 = puntero
	lw $t3, 0($t2) # $t3 = A[2]
	addiu $s0, $t3, 2 # temp = A[2] + 2
	
	# temp = *(puntero-2) + temp;
	lw $t2, 0($t1)
	addiu $t2, $t2, -8
	lw $t3, 0($t2)
	addu $s0, $s0, $t3
	
	# A[1] = temp;
	sw $s0, 4($t0)
	
	li $v0, 1
	move $a0, $s0
	syscall
	
	
	jr $ra
	