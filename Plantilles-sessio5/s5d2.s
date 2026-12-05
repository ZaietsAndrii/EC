	.data
V1:	.word 0:16		# int V1[16] = {0,...,0}
M:	.space 1024		# int M[16][16]
V2:	.space 64		# int V2[16]

	.text
	.globl main
main:
	la	$t4, V1		# $t4 = @V1
	la	$t5, M		# $t5 = @M
	la	$t6, V2		# $t6 = @V2
	move	$t0, $zero	# k = 0
for_k:
	slti	$t8, $t0, 4
	beq	$t8, $zero, fi_k	# if (k >= 4) salir
	move	$t1, $zero	# i = 0
for_i:
	slti	$t8, $t1, 16
	beq	$t8, $zero, fi_i	# if (i >= 16) salir
	move	$t3, $zero	# tmp = 0
	move	$t2, $zero	# j = 0
for_j:
	slti	$t8, $t2, 4
	beq	$t8, $zero, fi_j	# if (j >= 4) salir
	sll	$t7, $t0, 2	# 4*k
	addu	$t7, $t7, $t2	# col = 4*k + j
	sll	$t8, $t1, 4	# i*16
	addu	$t8, $t8, $t7	# i*16 + col
	sll	$t8, $t8, 2	# (i*16 + col)*4
	addu	$t8, $t5, $t8	# @M[i][col]
	lw	$t8, 0($t8)	# M[i][col]
	sll	$t9, $t7, 2	# col*4
	addu	$t9, $t6, $t9	# @V2[col]
	lw	$t9, 0($t9)	# V2[col]
	mult	$t8, $t9
	mflo	$t8		# M[i][col] * V2[col]
	addu	$t3, $t3, $t8	# tmp += ...
	addiu	$t2, $t2, 1	# j++
	b	for_j
fi_j:
	sll	$t8, $t1, 2	# i*4
	addu	$t8, $t4, $t8	# @V1[i]
	lw	$t9, 0($t8)	# V1[i]
	addu	$t9, $t9, $t3
	sw	$t9, 0($t8)	# V1[i] += tmp
	addiu	$t1, $t1, 1	# i++
	b	for_i
fi_i:
	addiu	$t0, $t0, 1	# k++
	b	for_k
fi_k:
	jr	$ra