// SPDX-License-Identifier: MIT
// T5 Q3: stores to a VGA palette entry and to the RAM, in two loops of the same shape.
    .text
    .globl main
    .type main, @function
main:
    addi    sp, sp, -16
    sw      ra, 12(sp)
    li      t1, 0x123456        # the value to store
    li      t2, 0x20000040      # VGA PALETTE[0]
    la      t3, cell            # a word in RAM
    li      t4, 100             # iterations of the VGA loop
    li      t5, 100             # iterations of the RAM loop

loop_dev:
    sw      t1, 0(t2)
    addi    t4, t4, -1
    nop
    nop
    bnez    t4, loop_dev

loop_ram:
    sw      t1, 0(t3)
    addi    t5, t5, -1
    nop
    nop
    bnez    t5, loop_ram

    la      a0, message
    call    puts
    li      a0, 0
    lw      ra, 12(sp)
    addi    sp, sp, 16
    ret
    .size main, . - main

    .data
    .balign 4
cell:
    .word 0

    .section .rodata
message:
    .string "storeq3: done"
