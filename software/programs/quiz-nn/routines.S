// SPDX-License-Identifier: MIT
// quiz-nn: write the routines of Problem E of the quiz here, in RV32I assembly.
// The contracts are in quiz-nn.h; the checks in main.c say what each routine
// must compute, and `make -C <task> quiz` prints what it costs.
//
// Rules: base RV32I only (no M, no CSR, no ecall: scripts/quiz-check.py reads this
// object file); a0 and a1 carry the arguments and the results; s0 to s11 and sp
// must come back as they were; a routine may call another one of this file.
// quiz_states (the array of states) is defined by main.c: use
// lui/addi with %hi(quiz_states) and %lo(quiz_states). The tables of the network
// come in through the pointer in a1 of quiz_net.
// Every routine below returns zeros, so every check fails until you replace it.

    .text

    .globl quiz_rank
    .type quiz_rank, @function
quiz_rank:                      # a0 = p * 1197 + o, p = a0, o = a1
    # 1197 = 9 * 133, 9 = 8 + 1, 133 = 128 + 4 + 1
    slli    t0, a0, 3       # 8p
    add     a0, a0, t0      # 9p

    slli    t1, a0, 7       # 128 * 9p
    slli    t2, a0, 2       # 4 * 9p
    add     t1, t1, t2      # 132 * 9p
    add     a0, a0, t1      # 133 * 9p
    add     a0, a0, a1
    ret
    .size quiz_rank, .-quiz_rank

    .globl quiz_slot
    .type quiz_slot, @function
quiz_slot:                      # a0 = quiz_states + 130 * i, i = a0

    slli    t0, a0, 7           # 128i
    slli    a0, a0, 1           # 2i
    add     a0, a0, t0          # 130i
    lui     t0, %hi(quiz_states)
    addi    t0, t0, %lo(quiz_states)
    add     a0, a0, t0
    ret

    .size quiz_slot, .-quiz_slot

    .globl quiz_state_copy
    .type quiz_state_copy, @function
quiz_state_copy:                # element dst = element src, dst = a0, src = a1 (even)
    lui     t0, %hi(quiz_states)
    addi    t0, t0, %lo(quiz_states)


    slli    t1, a0, 7           # 128d
    slli    a0, a0, 1           # 2d
    add     a0, a0, t1          # 130d
    add     a0, a0, t0          # base addr. of dest.
    slli    t1, a1, 7           # 128s
    slli    a1, a1, 1           # 2s
    add     a1, a1, t1          # 130s
    add     a1, a1, t0          # base addr. of source

    lw      t1, 0(a1)
    sw      t1, 0(a0)

    lw      t1, 4(a1)
    sw      t1, 4(a0)

    lw      t1, 8(a1)
    sw      t1, 8(a0)

    lw      t1, 12(a1)
    sw      t1, 12(a0)

    lw      t1, 16(a1)
    sw      t1, 16(a0)

    lw      t1, 20(a1)
    sw      t1, 20(a0)

    lw      t1, 24(a1)
    sw      t1, 24(a0)

    lw      t1, 28(a1)
    sw      t1, 28(a0)

    lw      t1, 32(a1)
    sw      t1, 32(a0)

    lw      t1, 36(a1)
    sw      t1, 36(a0)

    lw      t1, 40(a1)
    sw      t1, 40(a0)

    lw      t1, 44(a1)
    sw      t1, 44(a0)

    lw      t1, 48(a1)
    sw      t1, 48(a0)

    lw      t1, 52(a1)
    sw      t1, 52(a0)

    lw      t1, 56(a1)
    sw      t1, 56(a0)

    lw      t1, 60(a1)
    sw      t1, 60(a0)

    lw      t1, 64(a1)
    sw      t1, 64(a0)

    lw      t1, 68(a1)
    sw      t1, 68(a0)

    lw      t1, 72(a1)
    sw      t1, 72(a0)

    lw      t1, 76(a1)
    sw      t1, 76(a0)

    lw      t1, 80(a1)
    sw      t1, 80(a0)

    lw      t1, 84(a1)
    sw      t1, 84(a0)

    lw      t1, 88(a1)
    sw      t1, 88(a0)

    lw      t1, 92(a1)
    sw      t1, 92(a0)

    lw      t1, 96(a1)
    sw      t1, 96(a0)
    lw      t1, 100(a1)
    sw      t1, 100(a0)

    lw      t1, 104(a1)
    sw      t1, 104(a0)

    lw      t1, 108(a1)
    sw      t1, 108(a0)

    lw      t1, 112(a1)
    sw      t1, 112(a0)

    lw      t1, 116(a1)
    sw      t1, 116(a0)

    lw      t1, 120(a1)
    sw      t1, 120(a0)

    lw      t1, 124(a1)
    sw      t1, 124(a0)

    lh      t1, 128(a1)
    sh      t1, 128(a0)

    ret
    .size quiz_state_copy, .-quiz_state_copy

    .globl quiz_mul16
    .type quiz_mul16, @function
quiz_mul16:                     # a0 = a * b, a = a0, b = a1 from -4096 to 4096
    li      t0, 0               # product
    beqz    a1, mul16_zero

    srai    t1, a1, 31          # all 0 or all 1
    xor     t2, t1, a1          # b xor s
    sub     a1, t2, t1          # b xor s - s

mul16_loop:
    andi    t2, a1, 1           # LSB of b
    beqz    t2, mul16_skip
    add     t0, t0, a0

mul16_skip:
    slli    a0, a0, 1
    srli    a1, a1, 1
    bnez    a1, mul16_loop

    xor     t0, t0, t1          # r xor s
    sub     a0, t0, t1          # r xor s - s
    ret
mul16_zero:
    mv      a0, t0
    ret
    .size quiz_mul16, .-quiz_mul16

    .globl quiz_net
    .type quiz_net, @function
quiz_net:                       # a0 = the sine of u in Q4.12, u = a0, tables at a1
    addi    sp, sp, -32
    sw      ra, 28(sp)
    sw      s0, 24(sp)
    sw      s1, 20(sp)
    sw      s2, 16(sp)
    sw      s3, 12(sp)
    sw      s4, 8(sp)
    sw      s5, 4(sp)
    sw      s6, 0(sp)
    addi    s0, a0, 0
    mv      s2, a1
    lh      s1, 48(s2)
    slli    s1, s1, 12
    addi    s3, s2, 16
    addi    s5, s2, 50
    lui     s4, 8
    addi    s4, s4, -1
net_lp:
    lh      a0, 0(s2)           # W[j]
    addi    a1, s0, 0
    jal     ra, quiz_mul16
    srai    a0, a0, 12          # (W[j] * u) >> 12, toward minus infinity
    lh      t0, 16(s2)          # B[j]
    add     a0, a0, t0          # a0 = z, the pre-activation
    lui     t0, 4
    add     t1, a0, t0          # t1 = z + 16384
    slt     t2, t1, x0          # t2 = 1 if t1 is negative, else 0
    addi    t2, t2, -1
    and     t1, t1, t2          # t1 = max(t1, 0)
    sub     t2, t1, s4
    srai    t3, t2, 31
    and     t2, t2, t3
    add     t1, t2, s4          # t1 = min(t1, 32767)
    srli    t2, t1, 10          # t2 = i, the cell of the table
    slli    t2, t2, 1
    add     t2, t2, s5          # t2 -> TAB[i]
    lh      s6, 0(t2)           # s6 = TAB[i]
    lh      t3, 2(t2)
    sub     a0, t3, s6          # a0 = TAB[i+1] - TAB[i]
    andi    a1, t1, 1023        # a1 = f, the position inside the cell
    jal     ra, quiz_mul16
    srai    a0, a0, 10
    add     a1, s6, a0          # a1 = the activation of unit j
    lh      a0, 32(s2)          # V[j]
    jal     ra, quiz_mul16
    add     s1, s1, a0          # sum += V[j] * activation
    addi    s2, s2, 2
    bne     s2, s3, net_lp
    srai    a0, s1, 12
    lw      ra, 28(sp)
    lw      s0, 24(sp)
    lw      s1, 20(sp)
    lw      s2, 16(sp)
    lw      s3, 12(sp)
    lw      s4, 8(sp)
    lw      s5, 4(sp)
    lw      s6, 0(sp)
    addi    sp, sp, 32
    ret


    .size quiz_net, .-quiz_net

    .globl quiz_dfs
    .type quiz_dfs, @function
quiz_dfs:                       # a0 = sum over m = n..0 of (x ^ m), n = a0, x = a1
    beqz    a0, dfs_zero

    addi    sp, sp, -16
    sw      ra, 4(sp)
    sw      a0, 0(sp)
    addi    a0, a0, -1

    jal     ra, quiz_dfs

    lw      t0, 0(sp)

    xor     t0, t0, a1
    add     a0, a0, t0

    lw      ra, 4(sp)
    addi    sp, sp, 16
    ret

dfs_zero:
    mv      a0, a1
    ret

    .size quiz_dfs, .-quiz_dfs
