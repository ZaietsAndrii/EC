	.data
fib:	.space 40

	.text
	.globl main
main:
	# mejor no utilizar qui $s1 y $s2, pero no voy a hacerlo de nuevo
	# declaracion
	li $s0, 2
	la $s1, fib
	sw $zero, 0($s1)
	li $t1, 1
	sw $t1, 4($s1)
	
while: 
	slti $t0, $s0, 10
	beq $t0, $zero, fi
	
	# fib[i] = fib[i-1] + fib[i-2];
	sll $t1, $s0, 2
	addu $s2, $s1, $t1 # $s2 = &fib + i * 4
	lw $t1, -4($s2)
	lw $t2, -8($s2)
	addu $t3, $t1, $t2
	sw $t3, 0($s2)
	
	
	addiu $s0, $s0, 1
	b while
	
fi:
	jr $ra
	
	