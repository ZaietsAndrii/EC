        .data
A:      .word   3, 5, 7
puntero:.word   0

        .text
        .globl  main
main:
        # puntero = &A[2];
        la      $t0, A
        addiu   $t1, $t0, 8
        la      $t2, puntero
        sw      $t1, 0($t2)

        # temp = *puntero + 2;
        lw      $t1, 0($t2)
        lw      $t3, 0($t1)
        addiu   $s0, $t3, 2

        # temp = *(puntero-2) + temp;
        lw      $t1, 0($t2)
        addiu   $t1, $t1, -8
        lw      $t3, 0($t1)
        addu    $s0, $t3, $s0

        # A[1] = temp;
        la      $t0, A
        sw      $s0, 4($t0)

        # print_integer(temp);
        li      $v0, 1
        move    $a0, $s0
        syscall

        jr      $ra
