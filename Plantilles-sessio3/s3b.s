	# Sessio 3

	.data 
mat1:	.space 120 # 5*6*4
mat4:	.word 2, 3, 1, 2, 4, 3
col:	.word 2

	.text 
	.globl main
main:
	addiu $sp, $sp, -12
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $ra, 8($sp)

	la $s0, mat1
	la $s1, mat4
	move $a0, $s1 # mat4
	lw $a1, 8($a0) # mat4[0][2]
	la $a2, col
	lw $a2, 0($a2) # col
	jal subr # subr(mat4, mat4[0][2], col)
	sw $v0, 108($s0)
	
	move $a0, $s1 # mat4
	li $a1, 1
	li $a2, 1
	jal subr # subr(mat4, 1, 1)
	sw $v0, 0($s0)
	
	lw $s0, 0($sp)
	lw $s1, 4($sp)
	lw $ra, 8($sp)
	addiu $sp, $sp, 12
	jr $ra


subr:
	# $a0 = mat4; $a1 = i; $a2 = j
	la $t0, mat1
	li $t1, 6 # NC = 6
	mult $a2, $t1 # j * NC
	mflo $t1
	addi $t1, $t1, 5
	sll $t1, $t1, 2 # $t1 = (j * NC + 5) * 4 
	addu $t0, $t0, $t1 # $t0 = &mat1[j][5]
	
	li $t1, 3
	mult $a1, $t1
	mflo $t1 # i * NC
	addu $t1, $t1, $a2 # (i * NC + j)
	sll $t1, $t1, 2 # $t1 = (i * NC + j) * 4 
	addu $t1, $t1, $a0 # &x[i][j]
	lw $t1, 0($t1) # x[i][j]
	
	sw $t1, 0($t0) # mat1[j][5] = x[i][j]
	
	move $v0, $a1
	jr $ra


