// SPDX-License-Identifier: MIT
// T4 Q2: lw, nop, jalr through the loaded register, in a loop.
    .text
    .globl main
    .type main, @function
main:
    addi    sp, sp, -16
    sw      ra, 12(sp)
    la      t2, cell
    li      t4, 10
    la      t3, back
    sw      t3, 12(t2)
loop:
    addi    t4, t4, -1
    nop
    nop
    nop
    nop
    nop
    lw      a1, 12(t2)
    nop
    jalr    zero, 0(a1)
back:
    nop
    nop
    nop
    nop
    nop
    bnez    t4, loop
    la      a0, message
    call    puts
    li      a0, 0
    lw      ra, 12(sp)
    addi    sp, sp, 16
    ret
    .size main, . - main

    .data
    .balign 16
cell:
    .word 0, 0, 0, 0

    .section .rodata
message:
    .string "jalrq2: done"
