.data
w:        .asciiz "8754830094826456674949263746929"
resultat: .byte 0

	.text
	.globl main
main:
	addiu	$sp, $sp, -4
	sw	$ra, 0($sp)
	la	$a0, w
	li	$a1, 31
	jal	moda
	la	$s0, resultat
	sb	$v0, 0($s0)
	move	$a0, $v0
	li	$v0, 11
	syscall
	lw	$ra, 0($sp)
	addiu	$sp, $sp, 4
	jr 	$ra

nofares:
	li	$t0, 0x12345678
	move	$t1, $t0
	move	$t2, $t0
	move	$t3, $t0
	move	$t4, $t0
	move 	$t5, $t0
	move	$t6, $t0
	move 	$t7, $t0
	move 	$t8, $t0
	move 	$t9, $t0
	move	$a0, $t0
	move	$a1, $t0
	move	$a2, $t0
	move	$a3, $t0
	jr	$ra


moda:
	# int histo[10]    - 40 bytes, 0($sp)..39($sp)
	# char *vec = $s0  -  4 bytes, saved at 40($sp)
	# int num   = $s1  -  4 bytes, saved at 44($sp)
	# int k     = $s2  -  4 bytes, saved at 48($sp)
	# char max  = $s3  -  4 bytes, saved at 52($sp)
	# $ra              -  4 bytes, saved at 56($sp)
	addiu $sp, $sp, -60
	sw $s0, 40($sp)
	move $s0, $a0 # vec
	sw $s1, 44($sp)
	move $s1, $a1 # num
	sw $s2, 48($sp)
	sw $s3, 52($sp)
	sw $ra, 56($sp)

	li $s2, 0 # k = 0
	li $t0, 10
	move $t1, $sp # $t1 = &histo[0]
firstFor:
	beq $s2, $t0, firstFin
	sw $zero, 0($t1) # histo[k] = 0
	addiu $t1, $t1, 4
	addiu $s2, $s2, 1
	b firstFor
firstFin:
	li $s3, '0' # max = '0'
	li $s2, 0 # k = 0
secondFor:
	beq $s2, $s1, secondFin

	move $a0, $sp # $a0 = &histo[0]
	addu $a1, $s0, $s2 # $a1 = &vec[k]
	lb $a1, 0($a1) # $a1 = vec[k]
	addiu $a1, $a1, -48 # vec[k]-'0'
	addiu $a2, $s3, -48 # max-'0'

	jal update
	addiu $s3, $v0, 48 # max = '0' + update(histo, vec[k]-'0', max-'0');
	addiu $s2, $s2, 1 # k++

	b secondFor
secondFin:
	move $v0, $s3 # return max

	lw $s0, 40($sp)
	lw $s1, 44($sp)
	lw $s2, 48($sp)
	lw $s3, 52($sp)
	lw $ra, 56($sp)
	addiu $sp, $sp, 60
	jr $ra


update:
	# int *h    = $s0  - saved at 0($sp)
	# char i    = $s1  - saved at 4($sp)
	# char imax = $s2  - saved at 8($sp)
	# $ra              - saved at 12($sp)
	addiu $sp, $sp, -16
	sw $s0, 0($sp)
	move $s0, $a0 # h
	sw $s1, 4($sp)
	move $s1, $a1 # i
	sw $s2, 8($sp)
	move $s2, $a2 # imax
	sw $ra, 12($sp)

	jal nofares

	# h[i]++
	sll $t4, $s1, 2
	addu $t0, $s0, $t4 # &h[i]
	lw $t1, 0($t0) # h[i]
	addiu $t1, $t1, 1
	sw $t1, 0($t0)

	# if (h[i] > h[imax]) return i; else return imax;
	sll $t5, $s2, 2
	addu $t2, $s0, $t5 # &h[imax]
	lw $t3, 0($t2) # h[imax]
	ble $t1, $t3, else # h[i] <= h[imax]: go to else
	move $v0, $s1 # return i
	b fin
else:
	move $v0, $s2 # return imax
fin:
	lw $s0, 0($sp)
	lw $s1, 4($sp)
	lw $s2, 8($sp)
	lw $ra, 12($sp)
	addiu $sp, $sp, 16
	jr $ra