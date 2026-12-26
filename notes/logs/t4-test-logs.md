# T4 full logs

The complete outputs quoted in the HackMD note (CA HW3, section T4).

## Test logs

Commit `9d1fd18` for the program runs; `make test` and the riscv-tests at `258a673` (the same core: the commits after it add notes and programs only).

### *`make test`* (every spec on every variant, 500 random programs)

```
Run completed in 6 minutes, 29 seconds.
Total number of tests run: 44
Tests: succeeded 44, failed 0, canceled 0, ignored 0, pending 0
All tests passed.
```

### *`make test-riscv-tests VARIANT=Stall`*

```
  + rv32ui: 40 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 9 of 9 passed
  + rv32ui: 40 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 9 of 9 passed
  + rv32ui: 40 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 9 of 9 passed
Tests: succeeded 3, failed 0, canceled 0, ignored 0, pending 0
All tests passed.
```

### *`make test-riscv-tests VARIANT=Forward`*

```
  + rv32ui: 40 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 9 of 9 passed
  + rv32ui: 40 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 9 of 9 passed
  + rv32ui: 40 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 9 of 9 passed
Tests: succeeded 3, failed 0, canceled 0, ignored 0, pending 0
All tests passed.
```

### *`make test-riscv-tests VARIANT=EarlyBranch`*

```
  + rv32ui: 40 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 9 of 9 passed
  + rv32ui: 40 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 9 of 9 passed
  + rv32ui: 40 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 9 of 9 passed
Tests: succeeded 3, failed 0, canceled 0, ignored 0, pending 0
All tests passed.
```

### The *`MUTANT`* runs (each must fail, and exits nonzero)

`make test-riscv-tests VARIANT=Forward MUTANT=sra`: fails `rv32ui-lui`, `rv32ui-sra`, `rv32ui-srai`

```
- should pass every rv32ui, rv32um and t3mi test (mutant sra: must fail) *** FAILED ***
  + rv32ui: 37 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 9 of 9 passed
Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
*** 1 TEST FAILED ***
```

`make test-riscv-tests VARIANT=Forward MUTANT=mtip-bit5`: fails `t3mi-mtip` and `t3mi-wfi`

```
- should pass every rv32ui, rv32um and t3mi test (mutant mtip-bit5: must fail) *** FAILED ***
  + rv32ui: 40 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 7 of 9 passed
Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
*** 1 TEST FAILED ***
```

`make test-riscv-tests VARIANT=Forward MUTANT=no-forward-mem`: fails every rv32ui and rv32um test

```
- should pass every rv32ui, rv32um and t3mi test (mutant no-forward-mem: must fail) *** FAILED ***
  + rv32ui: 0 of 40 passed
  + rv32um: 0 of 8 passed
  + t3mi: 0 of 9 passed
Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
*** 1 TEST FAILED ***
```

`make test-riscv-tests VARIANT=EarlyBranch MUTANT=no-forward-mem`: stops at the assertion: EX and ID decide a branch differently

```
- should pass every rv32ui, rv32um and t3mi test (mutant no-forward-mem: must fail) *** FAILED ***
       0  [12720] %Error: CPU_Verification_Assert.sv:38: Assertion failed in TOP.svsimTestbench.dut.cpu.verification_assert: Assertion failed: EX and ID decide a branch differently
Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
*** 1 TEST FAILED ***
```

`make test-riscv-tests VARIANT=Stall MUTANT=no-flush`: fails every rv32ui and rv32um test

```
- should pass every rv32ui, rv32um and t3mi test (mutant no-flush: must fail) *** FAILED ***
  + rv32ui: 0 of 40 passed
  + rv32um: 0 of 8 passed
  + t3mi: 4 of 9 passed
Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
*** 1 TEST FAILED ***
```

`make test-riscv-tests VARIANT=Forward MUTANT=no-flush`: fails every rv32ui and rv32um test

```
- should pass every rv32ui, rv32um and t3mi test (mutant no-flush: must fail) *** FAILED ***
  + rv32ui: 0 of 40 passed
  + rv32um: 0 of 8 passed
  + t3mi: 4 of 9 passed
Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
*** 1 TEST FAILED ***
```

### *`make test-programs VARIANT=Stall`*

```
PASS add (exit 0, 1 lines, cycles=1273 instret=573)
PASS lw (exit 0, 1 lines, cycles=790 instret=358)
PASS beq (exit 0, 1 lines, cycles=455 instret=214)
PASS fibonacci (exit 0, 6 lines, cycles=3313496 instret=2552643)
PASS quicksort (exit 0, 2 lines, cycles=44838 instret=25609)
PASS sb (exit 0, 11 lines, cycles=22088 instret=10040)
PASS strings (exit 0, 9 lines, cycles=20989 instret=8573)
PASS muldiv (exit 0, 31 lines, cycles=251356 instret=92357)
PASS jit (exit 42, 1 lines, cycles=1499 instret=795)
PASS qrcode (exit 0, 132 lines, cycles=6591269 instret=3216386)
PASS dhrystone (exit 0, 17 lines, cycles=506351 instret=273149)
PASS duremark (exit 0, 7 lines, cycles=1655661 instret=941149)
PASS ecall (exit 0, 8 lines, cycles=8492 instret=4745)
PASS irqtrap (exit 0, 4 lines, cycles=63222 instret=31550)
PASS irqdiv (exit 0, 4 lines, cycles=171364 instret=34550)
PASS hazards (exit 0, 1 lines, cycles=894 instret=504)
PASS jalrq2 (exit 0, 1 lines, cycles=533 instret=305)
PASS csrrq3 (exit 0, 1 lines, cycles=1224 instret=650)
PASS perf (exit 0, 4 lines, cycles=29097 instret=12956)
PASS perfq3 (exit 0, 4 lines, cycles=27917 instret=12591)
PASS quiz-arith (exit 0, 7 lines, cycles=7758613 instret=3868072)
PASS quiz-sine (exit 0, 5 lines, cycles=10408685 instret=5557434)
PASS quiz-nn (exit 0, 7 lines, cycles=8400652 instret=4228291)
PASS quiz-enc (exit 0, 11 lines, cycles=8174187 instret=4441759)
check-model (expected): PASS (24 programs, T4, rv32im_zicsr)
```

### *`make test-programs VARIANT=Forward`*

```
PASS add (exit 0, 1 lines, cycles=1046 instret=573)
PASS lw (exit 0, 1 lines, cycles=642 instret=358)
PASS beq (exit 0, 1 lines, cycles=377 instret=214)
PASS fibonacci (exit 0, 6 lines, cycles=2872588 instret=2552643)
PASS quicksort (exit 0, 2 lines, cycles=33717 instret=25609)
PASS sb (exit 0, 11 lines, cycles=18554 instret=10040)
PASS strings (exit 0, 9 lines, cycles=17118 instret=8573)
PASS muldiv (exit 0, 31 lines, cycles=210910 instret=92357)
PASS jit (exit 42, 1 lines, cycles=1247 instret=795)
PASS qrcode (exit 0, 132 lines, cycles=4807481 instret=3216210)
PASS dhrystone (exit 0, 17 lines, cycles=389505 instret=273127)
PASS duremark (exit 0, 7 lines, cycles=1298923 instret=941127)
PASS ecall (exit 0, 8 lines, cycles=6743 instret=4745)
PASS irqtrap (exit 0, 4 lines, cycles=43780 instret=31550)
PASS irqdiv (exit 0, 4 lines, cycles=148867 instret=34550)
PASS hazards (exit 0, 1 lines, cycles=699 instret=504)
PASS jalrq2 (exit 0, 1 lines, cycles=457 instret=305)
PASS csrrq3 (exit 0, 1 lines, cycles=1164 instret=650)
PASS perf (exit 0, 4 lines, cycles=23452 instret=12912)
PASS perfq3 (exit 0, 4 lines, cycles=22883 instret=12569)
PASS quiz-arith (exit 0, 7 lines, cycles=5758988 instret=3868094)
PASS quiz-sine (exit 0, 5 lines, cycles=7805334 instret=5557434)
PASS quiz-nn (exit 0, 7 lines, cycles=5801211 instret=4228269)
PASS quiz-enc (exit 0, 11 lines, cycles=5648355 instret=4441759)
check-model (expected): PASS (24 programs, T4, rv32im_zicsr)
```

### *`make test-programs VARIANT=EarlyBranch`*

```
PASS add (exit 0, 1 lines, cycles=913 instret=573)
PASS lw (exit 0, 1 lines, cycles=564 instret=358)
PASS beq (exit 0, 1 lines, cycles=329 instret=214)
PASS fibonacci (exit 0, 6 lines, cycles=2741384 instret=2552643)
PASS quicksort (exit 0, 2 lines, cycles=31368 instret=25609)
PASS sb (exit 0, 11 lines, cycles=17482 instret=10040)
PASS strings (exit 0, 9 lines, cycles=16252 instret=8573)
PASS muldiv (exit 0, 31 lines, cycles=200319 instret=92357)
PASS jit (exit 42, 1 lines, cycles=1129 instret=795)
PASS qrcode (exit 0, 132 lines, cycles=4696591 instret=3216254)
PASS dhrystone (exit 0, 17 lines, cycles=364665 instret=273127)
PASS duremark (exit 0, 7 lines, cycles=1258425 instret=941149)
PASS ecall (exit 0, 8 lines, cycles=6481 instret=4745)
PASS irqtrap (exit 0, 4 lines, cycles=40247 instret=31550)
PASS irqdiv (exit 0, 4 lines, cycles=145376 instret=34550)
PASS hazards (exit 0, 1 lines, cycles=650 instret=504)
PASS jalrq2 (exit 0, 1 lines, cycles=416 instret=305)
PASS csrrq3 (exit 0, 1 lines, cycles=1132 instret=650)
PASS perf (exit 0, 4 lines, cycles=21776 instret=12912)
PASS perfq3 (exit 0, 4 lines, cycles=21152 instret=12569)
PASS quiz-arith (exit 0, 7 lines, cycles=5594127 instret=3868072)
PASS quiz-sine (exit 0, 5 lines, cycles=7491731 instret=5557434)
PASS quiz-nn (exit 0, 7 lines, cycles=5790876 instret=4228269)
PASS quiz-enc (exit 0, 11 lines, cycles=5428448 instret=4441759)
check-model (expected): PASS (24 programs, T4, rv32im_zicsr)
```

### *`make check-rv32emu VARIANT=Stall`*

```
PASS add (exit 0, a0 0, 1 lines, cycles=1273 instret=573)
PASS lw (exit 0, a0 0, 1 lines, cycles=790 instret=358)
PASS beq (exit 0, a0 0, 1 lines, cycles=455 instret=214)
PASS fibonacci (exit 0, a0 0, 6 lines, cycles=3313496 instret=2552643)
PASS quicksort (exit 0, a0 0, 2 lines, cycles=44838 instret=25609)
PASS sb (exit 0, a0 0, 11 lines, cycles=22088 instret=10040)
PASS strings (exit 0, a0 0, 9 lines, cycles=20989 instret=8573)
PASS muldiv (exit 0, a0 0, 31 lines, cycles=251356 instret=92357)
PASS jit (exit 42, a0 42, 1 lines, cycles=1499 instret=795)
PASS qrcode (exit 0, a0 0, 132 lines, cycles=6591269 instret=3216386)
PASS dhrystone (exit 0, a0 0, 17 lines, cycles=506351 instret=273149)
PASS duremark (exit 0, a0 0, 7 lines, cycles=1655661 instret=941149)
PASS hazards (exit 0, a0 0, 1 lines, cycles=894 instret=504)
PASS jalrq2 (exit 0, a0 0, 1 lines, cycles=533 instret=305)
PASS csrrq3 (exit 0, a0 0, 1 lines, cycles=1224 instret=650)
PASS quiz-arith (exit 0, a0 0, 7 lines, cycles=7758613 instret=3868072)
PASS quiz-sine (exit 0, a0 0, 5 lines, cycles=10408685 instret=5557434)
PASS quiz-nn (exit 0, a0 0, 7 lines, cycles=8400652 instret=4228291)
PASS quiz-enc (exit 0, a0 0, 11 lines, cycles=8174187 instret=4441759)
check-model (rv32emu): PASS (19 programs, T4, rv32im_zicsr)
```

### *`make check-rv32emu VARIANT=Forward`*

```
PASS add (exit 0, a0 0, 1 lines, cycles=1046 instret=573)
PASS lw (exit 0, a0 0, 1 lines, cycles=642 instret=358)
PASS beq (exit 0, a0 0, 1 lines, cycles=377 instret=214)
PASS fibonacci (exit 0, a0 0, 6 lines, cycles=2872588 instret=2552643)
PASS quicksort (exit 0, a0 0, 2 lines, cycles=33717 instret=25609)
PASS sb (exit 0, a0 0, 11 lines, cycles=18554 instret=10040)
PASS strings (exit 0, a0 0, 9 lines, cycles=17118 instret=8573)
PASS muldiv (exit 0, a0 0, 31 lines, cycles=210910 instret=92357)
PASS jit (exit 42, a0 42, 1 lines, cycles=1247 instret=795)
PASS qrcode (exit 0, a0 0, 132 lines, cycles=4807481 instret=3216210)
PASS dhrystone (exit 0, a0 0, 17 lines, cycles=389505 instret=273127)
PASS duremark (exit 0, a0 0, 7 lines, cycles=1298923 instret=941127)
PASS hazards (exit 0, a0 0, 1 lines, cycles=699 instret=504)
PASS jalrq2 (exit 0, a0 0, 1 lines, cycles=457 instret=305)
PASS csrrq3 (exit 0, a0 0, 1 lines, cycles=1164 instret=650)
PASS quiz-arith (exit 0, a0 0, 7 lines, cycles=5758988 instret=3868094)
PASS quiz-sine (exit 0, a0 0, 5 lines, cycles=7805334 instret=5557434)
PASS quiz-nn (exit 0, a0 0, 7 lines, cycles=5801211 instret=4228269)
PASS quiz-enc (exit 0, a0 0, 11 lines, cycles=5648355 instret=4441759)
check-model (rv32emu): PASS (19 programs, T4, rv32im_zicsr)
```

### *`make check-rv32emu VARIANT=EarlyBranch`*

```
PASS add (exit 0, a0 0, 1 lines, cycles=913 instret=573)
PASS lw (exit 0, a0 0, 1 lines, cycles=564 instret=358)
PASS beq (exit 0, a0 0, 1 lines, cycles=329 instret=214)
PASS fibonacci (exit 0, a0 0, 6 lines, cycles=2741384 instret=2552643)
PASS quicksort (exit 0, a0 0, 2 lines, cycles=31368 instret=25609)
PASS sb (exit 0, a0 0, 11 lines, cycles=17482 instret=10040)
PASS strings (exit 0, a0 0, 9 lines, cycles=16252 instret=8573)
PASS muldiv (exit 0, a0 0, 31 lines, cycles=200319 instret=92357)
PASS jit (exit 42, a0 42, 1 lines, cycles=1129 instret=795)
PASS qrcode (exit 0, a0 0, 132 lines, cycles=4696591 instret=3216254)
PASS dhrystone (exit 0, a0 0, 17 lines, cycles=364665 instret=273127)
PASS duremark (exit 0, a0 0, 7 lines, cycles=1258425 instret=941149)
PASS hazards (exit 0, a0 0, 1 lines, cycles=650 instret=504)
PASS jalrq2 (exit 0, a0 0, 1 lines, cycles=416 instret=305)
PASS csrrq3 (exit 0, a0 0, 1 lines, cycles=1132 instret=650)
PASS quiz-arith (exit 0, a0 0, 7 lines, cycles=5594127 instret=3868072)
PASS quiz-sine (exit 0, a0 0, 5 lines, cycles=7491731 instret=5557434)
PASS quiz-nn (exit 0, a0 0, 7 lines, cycles=5790876 instret=4228269)
PASS quiz-enc (exit 0, a0 0, 11 lines, cycles=5428448 instret=4441759)
check-model (rv32emu): PASS (19 programs, T4, rv32im_zicsr)
```

### *`make cosim-programs VARIANT=Stall`*

```
PASS fibonacci: 2552643 records in 3313496 cycles (760853 without a record) agree with the golden model, exit 0
PASS quicksort: 25609 records in 44838 cycles (19229 without a record) agree with the golden model, exit 0
PASS sb: 10040 records in 22088 cycles (12048 without a record) agree with the golden model, exit 0
PASS strings: 8573 records in 20989 cycles (12416 without a record) agree with the golden model, exit 0
PASS muldiv: 92357 records in 251356 cycles (158999 without a record) agree with the golden model, exit 0
PASS jit: 795 records in 1499 cycles (704 without a record) agree with the golden model, exit 42
PASS qrcode: 3216386 records in 6591269 cycles (3374883 without a record) agree with the golden model, exit 0
PASS dhrystone: 273149 records in 506351 cycles (233202 without a record) agree with the golden model, exit 0
PASS duremark: 941149 records in 1655661 cycles (714512 without a record) agree with the golden model, exit 0
PASS ecall: 4753 records in 8492 cycles (3739 without a record) agree with the golden model, exit 0
PASS perf: 12956 records in 29097 cycles (16141 without a record) agree with the golden model, exit 0
PASS irqtrap: 31558 records in 63222 cycles (31664 without a record) agree with the golden model, exit 0
PASS quiz-arith: 3868072 records in 7758613 cycles (3890541 without a record) agree with the golden model, exit 0
PASS quiz-sine: 5557434 records in 10408685 cycles (4851251 without a record) agree with the golden model, exit 0
PASS quiz-nn: 4228291 records in 8400652 cycles (4172361 without a record) agree with the golden model, exit 0
PASS quiz-enc: 4441759 records in 8174187 cycles (3732428 without a record) agree with the golden model, exit 0
```

### *`make cosim-programs VARIANT=Forward`*

```
PASS fibonacci: 2552643 records in 2872588 cycles (319945 without a record) agree with the golden model, exit 0
PASS quicksort: 25609 records in 33717 cycles (8108 without a record) agree with the golden model, exit 0
PASS sb: 10040 records in 18554 cycles (8514 without a record) agree with the golden model, exit 0
PASS strings: 8573 records in 17118 cycles (8545 without a record) agree with the golden model, exit 0
PASS muldiv: 92357 records in 210910 cycles (118553 without a record) agree with the golden model, exit 0
PASS jit: 795 records in 1247 cycles (452 without a record) agree with the golden model, exit 42
PASS qrcode: 3216210 records in 4807481 cycles (1591271 without a record) agree with the golden model, exit 0
PASS dhrystone: 273127 records in 389505 cycles (116378 without a record) agree with the golden model, exit 0
PASS duremark: 941127 records in 1298923 cycles (357796 without a record) agree with the golden model, exit 0
PASS ecall: 4753 records in 6743 cycles (1990 without a record) agree with the golden model, exit 0
PASS perf: 12912 records in 23452 cycles (10540 without a record) agree with the golden model, exit 0
PASS irqtrap: 31558 records in 43780 cycles (12222 without a record) agree with the golden model, exit 0
PASS quiz-arith: 3868094 records in 5758988 cycles (1890894 without a record) agree with the golden model, exit 0
PASS quiz-sine: 5557434 records in 7805334 cycles (2247900 without a record) agree with the golden model, exit 0
PASS quiz-nn: 4228269 records in 5801211 cycles (1572942 without a record) agree with the golden model, exit 0
PASS quiz-enc: 4441759 records in 5648355 cycles (1206596 without a record) agree with the golden model, exit 0
```

### *`make cosim-programs VARIANT=EarlyBranch`*

```
PASS fibonacci: 2552643 records in 2741384 cycles (188741 without a record) agree with the golden model, exit 0
PASS quicksort: 25609 records in 31368 cycles (5759 without a record) agree with the golden model, exit 0
PASS sb: 10040 records in 17482 cycles (7442 without a record) agree with the golden model, exit 0
PASS strings: 8573 records in 16252 cycles (7679 without a record) agree with the golden model, exit 0
PASS muldiv: 92357 records in 200319 cycles (107962 without a record) agree with the golden model, exit 0
PASS jit: 795 records in 1129 cycles (334 without a record) agree with the golden model, exit 42
PASS qrcode: 3216254 records in 4696591 cycles (1480337 without a record) agree with the golden model, exit 0
PASS dhrystone: 273127 records in 364665 cycles (91538 without a record) agree with the golden model, exit 0
PASS duremark: 941149 records in 1258425 cycles (317276 without a record) agree with the golden model, exit 0
PASS ecall: 4753 records in 6481 cycles (1728 without a record) agree with the golden model, exit 0
PASS perf: 12912 records in 21776 cycles (8864 without a record) agree with the golden model, exit 0
PASS irqtrap: 31558 records in 40247 cycles (8689 without a record) agree with the golden model, exit 0
PASS quiz-arith: 3868072 records in 5594127 cycles (1726055 without a record) agree with the golden model, exit 0
PASS quiz-sine: 5557434 records in 7491731 cycles (1934297 without a record) agree with the golden model, exit 0
PASS quiz-nn: 4228269 records in 5790876 cycles (1562607 without a record) agree with the golden model, exit 0
PASS quiz-enc: 4441759 records in 5428448 cycles (986689 without a record) agree with the golden model, exit 0
```

### *`make check-uart VARIANT=Stall`*

```
PASS uart (console on the UART): 62 bytes echoed in order, cycles=16829 instret=7274
PASS uart (console on PUTC): 62 bytes echoed in order, cycles=12235 instret=5830
check-model (uart): PASS
```

### *`make check-uart VARIANT=Forward`*

```
PASS uart (console on the UART): 62 bytes echoed in order, cycles=16788 instret=11719
PASS uart (console on PUTC): 62 bytes echoed in order, cycles=12063 instret=8440
check-model (uart): PASS
```

### *`make check-uart VARIANT=EarlyBranch`*

```
PASS uart (console on the UART): 62 bytes echoed in order, cycles=16772 instret=12895
PASS uart (console on PUTC): 62 bytes echoed in order, cycles=11986 instret=9205
check-model (uart): PASS
```
