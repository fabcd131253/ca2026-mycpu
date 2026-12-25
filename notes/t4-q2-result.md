### Q2 measurement

Prediction commit: 4398f59 (pushed before the runs)

Sequence (T4.Q2.SEQUENCE = load-nop-JALR), in a loop of 10 iterations in
`software/programs/jalrq2/main.S` (MANIFEST: `jalrq2 user T4`), with five
nops before the `lw` and after the target `back`:

```
8000007c  lw    a1, 12(t2)      # a1 <- address of back
80000080  nop
80000084  jalr  zero, 0(a1)     # jumps to back
80000088  back: nop
```

Commands (in `4-pipeline/`):

```
make sim VARIANT=Stall       ELF=../build/sw/mycpu/rv32im_zicsr/jalrq2.elf SIM_ARGS="+retire-log=jalrq2-Stall.log"
make sim VARIANT=Forward     ELF=../build/sw/mycpu/rv32im_zicsr/jalrq2.elf SIM_ARGS="+retire-log=jalrq2-Forward.log"
make sim VARIANT=EarlyBranch ELF=../build/sw/mycpu/rv32im_zicsr/jalrq2.elf SIM_ARGS="+retire-log=jalrq2-EarlyBranch.log"
```

Stall = `idle` cycles before the `jalr` record, flush = `idle` cycles after it
and before `back`. The same in all 10 iterations.

| Variant | Prediction (stall / flush) | Measured stall | Measured flush | Program cycles / instret |
|---------|----------------------------|----------------|----------------|--------------------------|
| Stall | 1/2| 1 | 2 | 533 / 305 |
| Forward | 0/2| 0 | 2 | 457 / 305 |
| EarlyBranch | 1/1| 1 | 1 | 416 / 305 |

Retire log, iteration 5 (fields other than pc and inst removed):

Stall:
```
pc=8000007c inst=00c3a583    lw   a1, 12(t2)
pc=80000080 inst=00000013    nop
idle 1
pc=80000084 inst=00058067    jalr zero, 0(a1)
idle 2
pc=80000088 inst=00000013    nop (back)
```

Forward:
```
pc=8000007c inst=00c3a583    lw   a1, 12(t2)
pc=80000080 inst=00000013    nop
pc=80000084 inst=00058067    jalr zero, 0(a1)
idle 2
pc=80000088 inst=00000013    nop (back)
```

EarlyBranch:
```
pc=8000007c inst=00c3a583    lw   a1, 12(t2)
pc=80000080 inst=00000013    nop
idle 1
pc=80000084 inst=00058067    jalr zero, 0(a1)
idle 1
pc=80000088 inst=00000013    nop (back)
```

### Explaination of Stall

Trace: `make sim VARIANT=EarlyBranch ELF=../build/sw/mycpu/rv32im_zicsr/jalrq2.elf SIM_ARGS="+trace=jalrq2-EarlyBranch.fst"`

(The screenshot is on hackmd.)

`io_stall` was high at the cycle 119, where the decoded instrcution was `jalr`. At the same cycle, `nop` was at the EX stage, and the instruction `lw` was at MEM stage. Since `jalr` needed to wait the value at MEM stage, which was not available yet, `io_satll` was high to let `jalr` wait for one cycle.

At cycle 120, `jalr` was passed to EX stage, but notice that `ex_valid` was not high since it was a stall. At the same time, the core had decided to jump, causing `io_redirect_valid` to be high.

Then we can see that `jalr` was passed to MEM stage at cycle 121, meanwhile, the state o `mem_valid` was passed successfully from `ex_valid` at cycle 120. Moreover, at cycle 121, because of the jump, there was no instruction decoded in ID stage, `io_deq_valid` was low.
