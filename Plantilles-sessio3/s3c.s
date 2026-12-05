	# Sessio 3

	.data 
mat:	.word 0,0,2,0,0,0
	.word 0,0,4,0,0,0
	.word 0,0,6,0,0,0
	.word 0,0,8,0,0,0
resultat:
	.word 0
	
	.text 
	.globl main
main:
	addiu $sp, $sp, -4
	sw $ra, 0($sp)
	
	la $a0, mat
	jal suma_col
	la $t0, resultat
	sw $v0, 0($t0)
	
	lw $ra, 0($sp)
	addiu $sp, $sp, 4
	
	jr $ra
	
suma_col:
	# $a0 = m
	li $t0, 0 # i
	li $t1, 0 # suma
	addiu $t2, $a0, 8 # $t2 = p = &m[0][2]
	li $t3, 4
	
for:
	bge $t0, $t3, end
	
	lw $t4, 0($t2)
	addu $t1, $t1, $t4
	addiu $t2, $t2, 24 # add stride
	
	addiu $t0, $t0, 1
	b for
end:
	move $v0, $t1
	jr $ra