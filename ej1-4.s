.data
dada:	.half	3
pdada:	.word	dada

	.text
	.globl	main
main:	la	$s0, dada
	la	$s1, pdada
	lw	$s2, 0($s1)
	lh	$s3, 0($s0)
	lh	$s4, 0($s2)
	jr	$ra