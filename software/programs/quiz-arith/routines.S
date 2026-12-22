// SPDX-License-Identifier: MIT
// quiz-arith: write the routines of Problem C of the quiz here, in RV32I
// assembly. The contracts are in quiz-arith.h; the checks in main.c say what each
// routine must compute, and `make -C <task> quiz` prints what it costs.
//
// Rules: base RV32I only (no M, no CSR, no ecall: scripts/quiz-check.py reads this
// object file); a0 and a1 carry the arguments and the results; s0 to s11 and sp
// must come back as they were; a routine may call another one of this file.
// Every routine below returns zeros, so every check fails until you replace it.

    .text

    .globl quiz_mulu
    .type quiz_mulu, @function
quiz_mulu:                      # a0 = a * b modulo 2^32, a = a0, b = a1
    beqz    a1, quiz_mulu_zero
    li      t0, 0
quiz_mulu_loop:
    andi    t1, a1, 1           # LSB of a1
    beqz    t1, quiz_mulu_skip
    add     t0, t0, a0
quiz_mulu_skip:
    slli    a0, a0, 1
    srli    a1, a1, 1
    bnez    a1, quiz_mulu_loop

    mv      a0, t0
    ret
quiz_mulu_zero:
    li      a0, 0
    ret
    .size quiz_mulu, .-quiz_mulu

    .globl quiz_qmul15
    .type quiz_qmul15, @function
quiz_qmul15:                    # a0 = a * b in Q15, rounded, a tie away from zero
    # treat a0 and a1 as unsigned
    slli    t0, a0, 16
    srli    t0, t0, 16          # keep lower 16 bits
    slli    t1, a1, 16
    srli    t1, t1, 16          # [t0, t1] = [al, bl]

    # no higher 16 bits

    srli    t2, a0, 16
    srli    t3, a1, 16          # [t2, t3] = [ah, bh]

    li      t4, 0               # t4 is the result of al * bl
    li      t5, 0               # t5 is the result of ah * bl
    beqz    t1, mul_end_g1
    addi    a5, t0, 0           # a5, a6 are shifted multiplicands
    addi    a6, t2, 0
    # do al * bl and ah * bl at the same time
loop_g1:
    andi    t6, t1, 1               # mask
    beqz    t6, mul_not_taken_g1    # compare
    add     t4, t4, a5              # add
    add     t5, t5, a6              # add
mul_not_taken_g1:
    srli    t1, t1, 1               # multiplier right shift
    slli    a5, a5, 1
    slli    a6, a6, 1
    bne     t1, x0, loop_g1
    # [t4, t5] = [al * bl, ah * bl]; t0, t2, t3 are in use
mul_end_g1:
    li      a5, 0               # a5 is the result of al * bh
    li      a6, 0               # a6 is the result of ah * bh
    beqz    t3, mul_end_g2
    addi    a3, t0, 0
    addi    a4, t2, 0
loop_g2:
    andi    t6, t3, 1               # mask
    beqz    t6, mul_not_taken_g2    # compare
    add     a5, a5, a3              # add
    add     a6, a6, a4              # add
mul_not_taken_g2:
    srli    t3, t3, 1               # shift
    slli    a3, a3, 1
    slli    a4, a4, 1
    bne     t3, x0, loop_g2
mul_end_g2:
    # a0 = a = ua, a1 = b = ub
    # t4 is al * bl, t5 is ah * bl, a5 is al * bh, a6 is ah * bh
    # t2, t3 are temp
    srli    t2, t5, 16          # high 16 bits of ah * bl
    srli    t3, a5, 16          # high 16 bits of al * bh
    add     t0, t2, t3
    add     t0, t0, a6          # (a6 is already high 32 bits of 64-bit product)

    slli    t2, t5, 16          # low 16 bits of ah * bl, putting on bit [31:16]
    slli    t3, a5, 16          # low 16 bits of al * bh, putting on bit [31:16]
    add     t1, t2, t3
    sltu    t6, t1, t2          # carry
    add     t0, t0, t6          # carry to high 32 bit
    add     t1, t1, t4
    sltu    t6, t1, t4
    add     t0, t0, t6
    # t0 is ph, t1 is pl

    bge     a0, x0, pos_a
    sub     t0, t0, a1
pos_a:
    bge     a1, x0, pos_b
    sub     t0, t0, a0
pos_b:
    srai    t6, t0, 31          # sign bit of p
    li      t2, 16384           # 1 << (Q - 1) = 16384
    add     t2, t2, t6          # 16384 + 0 or 16384 + (-1)

    add     t1, t1, t2
    sltu    t3, t1, t2
    add     t0, t0, t3      # carry

    srli    t1, t1, 15     # Q = 15
    slli    t0, t0, 17
    or      a0, t0, t1
    ret
    .size quiz_qmul15, .-quiz_qmul15

    .globl quiz_udivmod
    .type quiz_udivmod, @function
quiz_udivmod:                   # a0 = n / d, a1 = n % d (unsigned, d != 0)
    li      t6, 32              # counter
    li      t0, 0
quiz_udivmod_loop:
    slli    t0, t0, 1           # t0 is remainder
    srli    t1, a0, 31          # MSB of n
    or      t0, t0, t1          # remainder | MSB of n
    slli    a0, a0, 1

    bltu    t0, a1, quiz_udivmod_smaller
    sub     t0, t0, a1
    ori     a0, a0, 1
quiz_udivmod_smaller:
    addi    t6, t6, -1
    beqz    t6, quiz_udivmod_end
    j       quiz_udivmod_loop
quiz_udivmod_end:
    mv      a1, t0
    ret
    .size quiz_udivmod, .-quiz_udivmod

    .globl quiz_isqrt
    .type quiz_isqrt, @function
quiz_isqrt:                     # a0 = floor(sqrt(x)), a1 = x - a0 * a0
    li      t0, 0               # r
    li      t1, 0               # root
    li      t6, 16              # counter

quiz_isqrt_loop:

    slli    t0, t0, 2
    srli    t2, a0, 30          # MS2B of a0
    or      t0, t0, t2
    slli    a0, a0, 2
    slli    t1, t1, 1           # root << 1

    slli    t3, t1, 1           # t3 is trial root here
    ori     t3, t3, 1

    bltu    t0, t3, quiz_isqrt_smaller
    sub     t0, t0, t3
    ori     t1, t1, 1
quiz_isqrt_smaller:
    addi    t6, t6, -1
    beqz    t6, quiz_isqrt_end
    j       quiz_isqrt_loop

quiz_isqrt_end:
    mv      a0, t1
    mv      a1, t0
    ret
    .size quiz_isqrt, .-quiz_isqrt

    .globl quiz_smin
    .type quiz_smin, @function
quiz_smin:                      # a0 = the smaller of a0 and a1 (signed)

    blt     a0, a1, quiz_smin_a0 # a0 is smaller than a1
quiz_smin_a1:
    mv      a0, a1  # move a1 to a0
quiz_smin_a0:
    ret
    .size quiz_smin, .-quiz_smin

    .globl quiz_clz5
    .type quiz_clz5, @function
quiz_clz5:                      # a0 = the leading zeros of a0 (a0 != 0)
    li      t0, 16              # shift amount
    li      t6, 32              # default counter
quiz_clz5_loop:
    srl     t1, a0, t0          # shift for t0 bits
    beqz    t1, quiz_clz5_is_zero
# not zero
    sub     t6, t6, t0
    mv      a0, t1
quiz_clz5_is_zero:
    srli    t0, t0, 1
    bnez    t0, quiz_clz5_loop
quiz_clz5_end:
    sub     a0, t6, a0
    ret
    .size quiz_clz5, .-quiz_clz5
