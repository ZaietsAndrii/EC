	.data
signe:		.word 0
exponent:	.word 0
mantissa:	.word 0
cfixa:		.word 0x7FFFFFFF
cflotant:	.float 0.0

	.text
	.globl main
main:
	addiu	$sp, $sp, -4
	sw	$ra, 0($sp)

	la	$t0, cfixa
	lw	$a0, 0($t0)
	la	$a1, signe
	la	$a2, exponent
	la	$a3, mantissa
	jal	descompon

	la	$a0, signe
	lw	$a0,0($a0)
	la	$a1, exponent
	lw	$a1,0($a1)
	la	$a2, mantissa
	lw	$a2,0($a2)
	jal	compon

	la	$t0, cflotant
	swc1	$f0, 0($t0)

	lw	$ra, 0($sp)
	addiu	$sp, $sp, 4
	jr	$ra


descompon:
	# $a0 = cfixa; $a1 = &signe; $a2 = &exponent; $a3 = &mantissa
	
	# *s = (cf < 0);
	
	# overcomplicated option
	# li $t0, 0x7FFFFFFF
	# sltu $t0, $t0, $a0 # $t0 < $a0 ? 1 : 0
	
	# best
	slt $t0, $a0, $zero
	
	sw $t0, 0($a1)
	
	# cf = cf << 1; 
	sll $a0, $a0, 1
	
	# if (cf == 0) exp = 0; 
	bne $a0, $zero, else
	move $t0, $zero
	b fin
	
	#else
else:
	li $t0, 18
while:	
	blt $a0, $zero, fiWhile
	sll $a0, $a0, 1
	addiu $t0, $t0, -1
	b while
fiWhile:
	# cf = (cf >> 8) & 0x7FFFFF;
	srl $t1, $a0, 8
	li $t2, 0x7FFFFF
	and $a0, $t1, $t2
	
	# exp = exp + 127;
	addiu $t0, $t0, 127
fin:	
	sw $t0, 0($a2)
	sw $a0, 0($a3)
	jr $ra

compon:
	# $a0 = signe; $a1 = exponent; $a2 = mantissa
	sll $a0, $a0, 31
	sll $a1, $a1, 23
	or $t0, $a0, $a1
	or $t0, $t0, $a2
	mtc1 $t0, $f0
	jr $ra
