	.data
result:	.word 0
num:	.byte 'a'

	.text
	.globl main
main:
	la   $t0, num
	lb   $t1, 0($t0)
	la   $t0, result

	li   $t2, 'a'
	blt  $t1, $t2, upper
	li   $t2, 'z'
	ble  $t1, $t2, isLetter

upper:
	li   $t2, 'A'
	blt  $t1, $t2, elseIf
	li   $t2, 'Z'
	bgt  $t1, $t2, elseIf

isLetter:
	b    final

elseIf:
	li   $t2, '0'
	blt  $t1, $t2, other
	li   $t2, '9'
	bgt  $t1, $t2, other
	addi $t1, $t1, -48
	b    final

other:
	li   $t1, -1

final:
	sw   $t1, 0($t0)

	jr   $ra
