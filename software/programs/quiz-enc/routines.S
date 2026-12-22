// SPDX-License-Identifier: MIT
// quiz-enc: write the instruction builders of Problem A of the quiz here, in RV32I
// assembly. The contracts are in quiz-enc.h; the checks in main.c say what each
// routine must return, and `make -C <task> quiz` prints what it costs.
//
// Rules: base RV32I only (no M, no CSR, no ecall: scripts/quiz-check.py reads this
// object file); the arguments are in a0, a1, ... and the word comes back in a0; s0 to
// s11 and sp must come back as they were; a routine may call another one of this file.
// Every routine below returns zero, so every check fails until you replace it.

    .text

    .globl quiz_mk_i
    .type quiz_mk_i, @function
quiz_mk_i:                      # a0 = opcode, a1 = funct3, a2 = rd, a3 = rs1, a4 = imm (12 bits)
    slli    a2, a2, 7
    or      a0, a0, a2          # opcode + rd
    slli    a1, a1, 12
    or      a0, a0, a1          # opcode + rd + funct3
    slli    a3, a3, 15
    or      a0, a0, a3          # opcode + rd + funct3 + rs1
    slli    a4, a4, 20
    or      a0, a0, a4
    ret
    .size quiz_mk_i, .-quiz_mk_i

    .globl quiz_mk_s
    .type quiz_mk_s, @function
quiz_mk_s:                      # a0 = funct3, a1 = rs1, a2 = rs2, a3 = imm (-2048 to 2047)
    andi    t0, a3, 31          # t0 = imm[4:0]
    srli    a3, a3, 5

    slli    t0, t0, 7
    ori     t0, t0, 35          # opcode + imm[4:0]
    slli    a0, a0, 12
    or      a0, a0, t0          # opcode + imm[4:0] + funct3
    slli    a1, a1, 15
    or      a0, a0, a1          # opcode + imm[4:0] + funct3 + rs1
    slli    a2, a2, 20
    or      a0, a0, a2          # opcode + imm[4:0] + funct3 + rs1 + rs2
    slli    a3, a3, 25
    or      a0, a0, a3
    ret
    .size quiz_mk_s, .-quiz_mk_s

    .globl quiz_mk_b
    .type quiz_mk_b, @function
quiz_mk_b:                      # a0 = funct3, a1 = rs1, a2 = rs2, a3 = off (even, -4096 to 4094)
    slli    t0, a0, 12          # funct3 to bits 14 to 12
    slli    t1, a1, 15          # rs1 to bits 19 to 15
    or      t0, t0, t1
    slli    t1, a2, 20          # rs2 to bits 24 to 20
    or      t0, t0, t1
    ori     t0, t0, 99          # opcode of the branch group
    slli    t1, a3, 19          # bit 12 of the offset lands at bit 31
    lui     t2, 0x80000         # mask for that field
    and     t1, t1, t2
    or      t0, t0, t1
    slli    t1, a3, 20  # offset bits 10 to 5 land at bits 30 to 25
    lui     t2, 0x7E000         # mask for that field
    and     t1, t1, t2
    or      t0, t0, t1
    andi    t1, a3, 30          # mask for bits 4 to 1 of the offset
    slli    t1, t1, 7           # they land at bits 11 to 8
    or      t0, t0, t1
    srli    t1, a3, 4           # bit 11 of the offset lands at bit 7
    andi    t1, t1, 128
    or      t0, t0, t1
    addi    a0, t0, 0
    ret
    .size quiz_mk_b, .-quiz_mk_b

    .globl quiz_mk_j
    .type quiz_mk_j, @function
quiz_mk_j:                      # a0 = rd, a1 = off (even, -1048576 to 1048574)
    # 0x6F (jal)
    li      t0, 0x6F
    slli    a0, a0, 7
    or      a0, a0, t0          # opcode + rd

    andi    t0, a1, 2046        # imm[10:1] + 0
    srli    a1, a1, 11

    andi    t1, a1, 1           # imm[11]
    srli    a1, a1, 1

    andi    t2, a1, 255         # imm[19:12]
    srli    a1, a1, 8           # imm[20] (lowest bit)

    slli    t1, t1, 8
    or      t1, t1, t2          # imm[11|19:12]

    slli    t0, t0, 8
    or      t0, t0, t1          # imm[10:1|11|19:12]

    slli    a1, a1, 19
    or      a1, a1, t0          # imm[20|10:1|11|19:12]
    slli    a1, a1, 12
    or      a0, a0, a1
    ret

    .size quiz_mk_j, .-quiz_mk_j

    .globl quiz_mk_u
    .type quiz_mk_u, @function
quiz_mk_u:                      # a0 = opcode (lui 0x37, auipc 0x17), a1 = rd, a2 = imm20
    # 7bits : 7F, 127
    # 5bits: 1F, 31
    slli    a1, a1, 7
    or      a0, a0, a1          # opcode + rd
    slli    a2, a2, 12
    or      a0, a0, a2          # opcode + rd + imm
    ret
    .size quiz_mk_u, .-quiz_mk_u
