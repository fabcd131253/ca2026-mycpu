### Q3 measurement

Prediction commit: 701a5e9 (pushed before the runs)

Program `software/programs/csrrq3/main.S` (MANIFEST: `csrrq3 user T4`),
100 iterations of the predicted loop:

```
80000050  loop: csrr  t0, mcycle
80000054        addi  t4, t4, -1
80000058        nop
8000005c        nop
80000060        bnez  t4, loop
```

(`.option arch, +zicsr` at the top of the file, so that its rv32i build assembles.)

Commands (in `4-pipeline/`):

```
make sim VARIANT=Stall       ELF=../build/sw/mycpu/rv32im_zicsr/csrrq3.elf SIM_ARGS="+retire-log=csrrq3-Stall.log"
make sim VARIANT=Forward     ELF=../build/sw/mycpu/rv32im_zicsr/csrrq3.elf SIM_ARGS="+retire-log=csrrq3-Forward.log"
make sim VARIANT=EarlyBranch ELF=../build/sw/mycpu/rv32im_zicsr/csrrq3.elf SIM_ARGS="+retire-log=csrrq3-EarlyBranch.log"
make obs PROG=csrrq3 VARIANT=Forward
make obs PROG=csrrq3 VARIANT=EarlyBranch
```

Cycles per iteration = difference of the `mcycle` values that two consecutive
`csrr` write to `t0` (99 differences per run, all equal).

| Variant | Prediction (cycles / CPI) | Measured cycles per iteration | Measured CPI | Program cycles / instret |
|---------|---------------------------|-------------------------------|--------------|--------------------------|
| Stall | 9/1.8| 9 | 1.8 | 1224 / 650 |
| Forward | 9/1.8| 9 | 1.8 | 1164 / 650 |
| EarlyBranch | 9/1.8| 9 | 1.8 | 1132 / 650 |

Every predicted value is precisely the same as measured value.

Retire log, iteration 50 (the same on all three variants; `val` of `csrr` is `mcycle`):

```
pc=80000050 csrr t0, mcycle    t0 <- 0x1e3 (Forward)
idle 2
pc=80000054 addi t4, t4, -1
pc=80000058 nop
pc=8000005c nop
pc=80000060 bnez t4, loop
idle 2
pc=80000050 csrr t0, mcycle    t0 <- 0x1ec (Forward): 0x1ec - 0x1e3 = 9
```

Pipeline probes of the observation bundle, iteration 50 (which bubble is which):

| Variant | Flush (event 5) | csrr waits in ID (other) | Younger addi waits (other) | Per iteration |
|---------|-----------------|--------------------------|----------------------------|---------------|
| Forward | 2: `bnez` redirects in EX at cycle 479, MEM idle at 481, 482 | 0: `csrr` reaches ID at 481 with EX and MEM empty | 2: `addi` held at 482, 483, MEM idle at 484, 485 | flush 2 + other 2 |
| EarlyBranch | 1: `bnez` redirects in ID at cycle 474, MEM idle at 477 | 1: `csrr` held at 476 (`bnez` in MEM), MEM idle at 478 | 2: `addi` held at 478, 479, MEM idle at 480, 481 | flush 1 + other 3 |

Stall has the same retire log as Forward (its branch is resolved in EX too).


#### A younger instruction that reads the csrr's result

From the probe table, we know that when `csrr` is in the pipeline, the core will block the progress of younger instructions. Only when `csrr` is at MEM stage, a younger instruction can move on to the next stage. When a younger instruction moves to ID stage from IF stage, `csrr` is at WB stage and `mcycle` can be read. Thus, there is no `load-use` bubble, instead, there are only `other` bubble caused by `csrr`.
