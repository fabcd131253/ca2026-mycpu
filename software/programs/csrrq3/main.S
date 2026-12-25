// SPDX-License-Identifier: MIT
// T4 Q3: csrr mcycle in every iteration of a loop.
    .option arch, +zicsr
    .text
    .globl main
    .type main, @function
main:
    addi    sp, sp, -16
    sw      ra, 12(sp)
    li      t4, 100
loop:
    csrr    t0, mcycle
    addi    t4, t4, -1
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

    .section .rodata
message:
    .string "csrrq3: done"
