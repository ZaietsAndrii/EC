	.data
mat1:	.space 120 # 5*6*4
mat2:	.space 15 # 3*5*1
	.align 3
mat3:	.space 32 # 2*2*8
mat4:	.word 2, 3, 1, 2, 4, 3

	.text
	.globl main
main:	
	la $t0 mat1
	li $t1 4 # i
	li $t2 3 # j
	li $t3 6 # NC
	mult $t1 $t3 # i * NC
	mflo $t1
	addu $t1, $t1, $t2 # $t1 = (i * NC) + j
	sll $t1, $t1, 2 # $t1 * NB
	addu $t0, $t0, $t1 # @mat1[4][3]
	
	jr $ra