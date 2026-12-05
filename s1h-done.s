	.data
cadena:	.byte	-1, -1, -1, -1, -1, -1
vec:	.word	5, 6, 8, 9, 1

	.text
	.globl	main
main:
	li	$s0, 0

while:
	li	$t0, 5
	bge	$s0, $t0, fi
	li	$t1, 4
	subu	$t1, $t1, $s0
	sll	$t1, $t1, 2
	la	$t2, vec
	addu	$t2, $t2, $t1
	lw	$t3, 0($t2)
	addiu	$t3, $t3, '0'
	la	$t2, cadena
	addu	$t2, $t2, $s0
	sb	$t3, 0($t2)
	addiu	$s0, $s0, 1
	b	while

fi:
	la	$t0, cadena
	sb	$zero, 5($t0)
	li	$v0, 4
	la	$a0, cadena
	syscall
	jr	$ra