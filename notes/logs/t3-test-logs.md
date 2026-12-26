# T3 full logs

The complete outputs quoted in the HackMD note (CA HW3, section T3).

## Test logs

### `make test` (500 random programs)

```
Run completed in 1 minute, 55 seconds.
Tests: succeeded 141, failed 0, canceled 0, ignored 0, pending 0
All tests passed.
```

### `make test-riscv-tests`

```
  + rv32ui: 40 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 9 of 9 passed
Tests: succeeded 1, failed 0, canceled 0, ignored 0, pending 0
All tests passed.
```

### The four `MUTANT` runs (each must fail)

`make test-riscv-tests MUTANT=sra`: fails `rv32ui-lui`, `rv32ui-sra`, `rv32ui-srai`, and exits nonzero

```
- should pass every rv32ui, rv32um and t3mi test (mutant sra: must fail) *** FAILED ***
  + rv32ui: 37 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 9 of 9 passed
Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
*** 1 TEST FAILED ***
```

`make test-riscv-tests MUTANT=no-sign-fix`: fails `rv32um-div`, `rv32um-rem`, and exits nonzero

```
- should pass every rv32ui, rv32um and t3mi test (mutant no-sign-fix: must fail) *** FAILED ***
  + rv32ui: 40 of 40 passed
  + rv32um: 6 of 8 passed
  + t3mi: 9 of 9 passed
Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
*** 1 TEST FAILED ***
```

`make test-riscv-tests MUTANT=mtip-bit5`: fails `t3mi-mtip`, `t3mi-wfi`, and exits nonzero

```
- should pass every rv32ui, rv32um and t3mi test (mutant mtip-bit5: must fail) *** FAILED ***
  + rv32ui: 40 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 7 of 9 passed
Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
*** 1 TEST FAILED ***
```

`make test-riscv-tests MUTANT=mret-no-mpie`: fails `t3mi-mret`, `t3mi-vectored`, and exits nonzero

```
- should pass every rv32ui, rv32um and t3mi test (mutant mret-no-mpie: must fail) *** FAILED ***
  + rv32ui: 40 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 7 of 9 passed
Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
*** 1 TEST FAILED ***
```

### `make test-programs`

```
PASS add (exit 0, 1 lines, cycles=573 instret=573)
PASS lw (exit 0, 1 lines, cycles=358 instret=358)
PASS beq (exit 0, 1 lines, cycles=214 instret=214)
PASS fibonacci (exit 0, 6 lines, cycles=2552643 instret=2552643)
PASS quicksort (exit 0, 2 lines, cycles=26153 instret=25609)
PASS sb (exit 0, 11 lines, cycles=14664 instret=10040)
PASS strings (exit 0, 9 lines, cycles=13605 instret=8573)
PASS muldiv (exit 0, 31 lines, cycles=176923 instret=92357)
PASS jit (exit 42, 1 lines, cycles=795 instret=795)
PASS qrcode (exit 0, 132 lines, cycles=3722192 instret=3215286)
PASS dhrystone (exit 0, 17 lines, cycles=276147 instret=272951)
PASS duremark (exit 0, 7 lines, cycles=945691 instret=940863)
PASS ecall (exit 0, 8 lines, cycles=4889 instret=4745)
PASS irqtrap (exit 0, 4 lines, cycles=35528 instret=31550)
PASS irqdiv (exit 0, 4 lines, cycles=140634 instret=34550)
PASS perf (exit 0, 4 lines, cycles=17028 instret=12846)
PASS perfq3 (exit 0, 4 lines, cycles=16345 instret=12503)
PASS quiz-arith (exit 0, 7 lines, cycles=4148232 instret=3868072)
PASS quiz-sine (exit 0, 5 lines, cycles=5560676 instret=5557412)
PASS quiz-nn (exit 0, 7 lines, cycles=4236271 instret=4228247)
PASS quiz-enc (exit 0, 11 lines, cycles=4445499 instret=4441759)
check-model (expected): PASS (21 programs, T3, rv32im_zicsr)
```

### `make check-rv32emu`

```
PASS add (exit 0, a0 0, 1 lines, cycles=573 instret=573)
PASS lw (exit 0, a0 0, 1 lines, cycles=358 instret=358)
PASS beq (exit 0, a0 0, 1 lines, cycles=214 instret=214)
PASS fibonacci (exit 0, a0 0, 6 lines, cycles=2552643 instret=2552643)
PASS quicksort (exit 0, a0 0, 2 lines, cycles=26153 instret=25609)
PASS sb (exit 0, a0 0, 11 lines, cycles=14664 instret=10040)
PASS strings (exit 0, a0 0, 9 lines, cycles=13605 instret=8573)
PASS muldiv (exit 0, a0 0, 31 lines, cycles=176923 instret=92357)
PASS jit (exit 42, a0 42, 1 lines, cycles=795 instret=795)
PASS qrcode (exit 0, a0 0, 132 lines, cycles=3722192 instret=3215286)
PASS dhrystone (exit 0, a0 0, 17 lines, cycles=276147 instret=272951)
PASS duremark (exit 0, a0 0, 7 lines, cycles=945691 instret=940863)
PASS quiz-arith (exit 0, a0 0, 7 lines, cycles=4148232 instret=3868072)
PASS quiz-sine (exit 0, a0 0, 5 lines, cycles=5560676 instret=5557412)
PASS quiz-nn (exit 0, a0 0, 7 lines, cycles=4236271 instret=4228247)
PASS quiz-enc (exit 0, a0 0, 11 lines, cycles=4445499 instret=4441759)
check-model (rv32emu): PASS (16 programs, T3, rv32im_zicsr)
```

### `make cosim-programs`

```
PASS quicksort: 25609 records in 26153 cycles (544 without a record) agree with the golden model, exit 0
PASS sb: 10040 records in 14664 cycles (4624 without a record) agree with the golden model, exit 0
PASS strings: 8573 records in 13605 cycles (5032 without a record) agree with the golden model, exit 0
PASS muldiv: 92357 records in 176923 cycles (84566 without a record) agree with the golden model, exit 0
PASS qrcode: 3215286 records in 3722192 cycles (506906 without a record) agree with the golden model, exit 0
PASS dhrystone: 272951 records in 276147 cycles (3196 without a record) agree with the golden model, exit 0
PASS duremark: 940863 records in 945691 cycles (4828 without a record) agree with the golden model, exit 0
PASS ecall: 4753 records in 4889 cycles (136 without a record) agree with the golden model, exit 0
PASS perf: 12846 records in 17028 cycles (4182 without a record) agree with the golden model, exit 0
PASS irqtrap: 31558 records in 35528 cycles (3970 without a record) agree with the golden model, exit 0
PASS quiz-arith: 3868072 records in 4148232 cycles (280160 without a record) agree with the golden model, exit 0
PASS quiz-sine: 5557412 records in 5560676 cycles (3264 without a record) agree with the golden model, exit 0
PASS quiz-nn: 4228247 records in 4236271 cycles (8024 without a record) agree with the golden model, exit 0
PASS quiz-enc: 4441759 records in 4445499 cycles (3740 without a record) agree with the golden model, exit 0
PASS fibonacci: 2552643 records in 2552643 cycles (0 without a record) agree with the golden model, exit 0
PASS jit: 795 records in 795 cycles (0 without a record) agree with the golden model, exit 42
```

### `make check-uart`

```
PASS uart (console on the UART): 62 bytes echoed in order, cycles=16734 instret=16598
PASS uart (console on PUTC): 62 bytes echoed in order, cycles=11771 instret=11635
```
