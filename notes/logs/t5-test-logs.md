# T5 full logs

The complete outputs quoted in the HackMD note (CA HW3, section T5).

## Test logs

Commit `66ff51c` (after the rebase; `make test` at `b928192`, the same code).

### `make test` (every spec, 20 random programs per system)

```
Run completed in 5 minutes, 49 seconds.
Total number of tests run: 116
Tests: succeeded 116, failed 0, canceled 0, ignored 0, pending 0
All tests passed.
```

### `make test-riscv-tests`

```
  + rv32ui: 40 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 9 of 9 passed
  + t5bus: 4 of 4 passed
  + rv32ui: 40 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 9 of 9 passed
  + t5bus: 4 of 4 passed
  + rv32ui: 40 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 9 of 9 passed
  + t5bus: 4 of 4 passed
Tests: succeeded 3, failed 0, canceled 0, ignored 0, pending 0
All tests passed.
```

### The `MUTANT` runs (`make -C 5-soc list-mutants`; each must fail, and exits nonzero)

`make test-riscv-tests MUTANT=no-decerr`

```
- should pass every rv32ui, rv32um, t3mi and t5bus test (mutant no-decerr: must fail) *** FAILED ***
  + rv32ui: 40 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 8 of 9 passed
  + t5bus: 3 of 4 passed
Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
*** 1 TEST FAILED ***
```

`make test-riscv-tests MUTANT=ram-wstrb-reversed`

```
- should pass every rv32ui, rv32um, t3mi and t5bus test (mutant ram-wstrb-reversed: must fail) *** FAILED ***
  + rv32ui: 36 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 9 of 9 passed
  + t5bus: 4 of 4 passed
Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
*** 1 TEST FAILED ***
```

`make test-riscv-tests MUTANT=vga-no-id`

```
- should pass every rv32ui, rv32um, t3mi and t5bus test (mutant vga-no-id: must fail) *** FAILED ***
  + rv32ui: 40 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 9 of 9 passed
  + t5bus: 3 of 4 passed
Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
*** 1 TEST FAILED ***
```

`make test-riscv-tests MUTANT=uart-no-hold`

```
- should pass every rv32ui, rv32um, t3mi and t5bus test (mutant uart-no-hold: must fail) *** FAILED ***
  + rv32ui: 40 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 9 of 9 passed
  + t5bus: 3 of 4 passed
Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
*** 1 TEST FAILED ***
```

`make test-riscv-tests MUTANT=sra`

```
- should pass every rv32ui, rv32um, t3mi and t5bus test (mutant sra: must fail) *** FAILED ***
  + rv32ui: 37 of 40 passed
  + rv32um: 8 of 8 passed
  + t3mi: 9 of 9 passed
  + t5bus: 4 of 4 passed
Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
*** 1 TEST FAILED ***
```

### `make test-programs`

```
PASS add (exit 0, 1 lines, cycles=1466 instret=580)
PASS lw (exit 0, 1 lines, cycles=904 instret=365)
PASS beq (exit 0, 1 lines, cycles=527 instret=221)
PASS fibonacci (exit 0, 6 lines, cycles=3987500 instret=2552650)
PASS quicksort (exit 0, 2 lines, cycles=42871 instret=25616)
PASS sb (exit 0, 11 lines, cycles=23681 instret=10047)
PASS strings (exit 0, 9 lines, cycles=21200 instret=8580)
PASS muldiv (exit 0, 31 lines, cycles=252247 instret=92364)
PASS jit (exit 42, 1 lines, cycles=1728 instret=802)
PASS qrcode (exit 0, 132 lines, cycles=5920339 instret=3217141)
PASS dhrystone (exit 0, 17 lines, cycles=546127 instret=273310)
PASS duremark (exit 0, 7 lines, cycles=1781611 instret=941354)
PASS ecall (exit 0, 8 lines, cycles=9498 instret=4752)
PASS irqtrap (exit 0, 4 lines, cycles=49478 instret=31557)
PASS irqdiv (exit 0, 4 lines, cycles=154597 instret=34557)
PASS hazards (exit 0, 1 lines, cycles=908 instret=511)
PASS jalrq2 (exit 0, 1 lines, cycles=600 instret=312)
PASS csrrq3 (exit 0, 1 lines, cycles=1376 instret=657)
PASS perf (exit 0, 4 lines, cycles=30577 instret=13007)
PASS perfq3 (exit 0, 4 lines, cycles=29916 instret=12642)
PASS quiz-arith (exit 0, 7 lines, cycles=7373839 instret=3868101)
PASS quiz-sine (exit 0, 5 lines, cycles=10273813 instret=5557441)
PASS quiz-nn (exit 0, 7 lines, cycles=7486920 instret=4228298)
PASS quiz-enc (exit 0, 11 lines, cycles=7604921 instret=4441766)
check-model (expected): PASS (24 programs, T5, rv32im_zicsr)
```

### `make check-rv32emu`

```
PASS add (exit 0, a0 0, 1 lines, cycles=1466 instret=580)
PASS lw (exit 0, a0 0, 1 lines, cycles=904 instret=365)
PASS beq (exit 0, a0 0, 1 lines, cycles=527 instret=221)
PASS fibonacci (exit 0, a0 0, 6 lines, cycles=3987500 instret=2552650)
PASS quicksort (exit 0, a0 0, 2 lines, cycles=42871 instret=25616)
PASS sb (exit 0, a0 0, 11 lines, cycles=23681 instret=10047)
PASS strings (exit 0, a0 0, 9 lines, cycles=21200 instret=8580)
PASS muldiv (exit 0, a0 0, 31 lines, cycles=252247 instret=92364)
PASS jit (exit 42, a0 42, 1 lines, cycles=1728 instret=802)
PASS qrcode (exit 0, a0 0, 132 lines, cycles=5920339 instret=3217141)
PASS dhrystone (exit 0, a0 0, 17 lines, cycles=546127 instret=273310)
PASS duremark (exit 0, a0 0, 7 lines, cycles=1781611 instret=941354)
PASS hazards (exit 0, a0 0, 1 lines, cycles=908 instret=511)
PASS jalrq2 (exit 0, a0 0, 1 lines, cycles=600 instret=312)
PASS csrrq3 (exit 0, a0 0, 1 lines, cycles=1376 instret=657)
PASS quiz-arith (exit 0, a0 0, 7 lines, cycles=7373839 instret=3868101)
PASS quiz-sine (exit 0, a0 0, 5 lines, cycles=10273813 instret=5557441)
PASS quiz-nn (exit 0, a0 0, 7 lines, cycles=7486920 instret=4228298)
PASS quiz-enc (exit 0, a0 0, 11 lines, cycles=7604921 instret=4441766)
check-model (rv32emu): PASS (19 programs, T5, rv32im_zicsr)
```

### `make cosim-programs`

```
PASS fibonacci: 2552650 records in 3987500 cycles (1434850 without a record) agree with the golden model, exit 0
PASS quicksort: 25616 records in 42871 cycles (17255 without a record) agree with the golden model, exit 0
PASS sb: 10047 records in 23681 cycles (13634 without a record) agree with the golden model, exit 0
PASS strings: 8580 records in 21200 cycles (12620 without a record) agree with the golden model, exit 0
PASS muldiv: 92364 records in 252247 cycles (159883 without a record) agree with the golden model, exit 0
PASS jit: 802 records in 1728 cycles (926 without a record) agree with the golden model, exit 42
PASS qrcode: 3217141 records in 5920339 cycles (2703198 without a record) agree with the golden model, exit 0
PASS dhrystone: 273310 records in 546127 cycles (272817 without a record) agree with the golden model, exit 0
PASS duremark: 941354 records in 1781611 cycles (840257 without a record) agree with the golden model, exit 0
PASS ecall: 4760 records in 9498 cycles (4738 without a record) agree with the golden model, exit 0
PASS perf: 13007 records in 30577 cycles (17570 without a record) agree with the golden model, exit 0
PASS irqtrap: 31565 records in 49478 cycles (17913 without a record) agree with the golden model, exit 0
PASS vgatest: 679701 records in 1609895 cycles (930194 without a record) agree with the golden model, exit 0
PASS quiz-arith: 3868101 records in 7373839 cycles (3505738 without a record) agree with the golden model, exit 0
PASS quiz-sine: 5557441 records in 10273813 cycles (4716372 without a record) agree with the golden model, exit 0
PASS quiz-nn: 4228298 records in 7486920 cycles (3258622 without a record) agree with the golden model, exit 0
PASS quiz-enc: 4441766 records in 7604921 cycles (3163155 without a record) agree with the golden model, exit 0
```

### `make check-vga check-qr check-shell`

```
  RUN     vgatest.elf: 1 frame(s), cycles=1609895 instret=679701
  RUN     nyancat.elf: 1 frame(s), cycles=1609362 instret=513512
  PASS    vgatest-1: equals the golden frame
  PASS    nyancat-1: equals the golden frame
  RUN     vgatest.elf: 1 frame(s), cycles=1609895 instret=679701
  RUN     nyancat.elf: 1 frame(s), cycles=1609362 instret=513512
  PASS    vgatest-1: differs from the golden frame, as it must
  PASS    nyancat-1: differs from the golden frame, as it must
  OK      check-vga
  RUN     qrcode-vga.elf: 6 frame(s), cycles=13368058 instret=5300209
  PASS    qr-classic: decodes to https://github.com/sysprog21/ca2026-mycpu
  PASS    qr-color: decodes to https://github.com/sysprog21/ca2026-mycpu
  PASS    qr-dots: decodes to https://github.com/sysprog21/ca2026-mycpu
  PASS    qr-rounded: decodes to https://github.com/sysprog21/ca2026-mycpu
  PASS    qr-gradient: decodes to https://github.com/sysprog21/ca2026-mycpu
  PASS    qr-logo: decodes to https://github.com/sysprog21/ca2026-mycpu
  PASS    qr-classic: equals the golden frame
  PASS    qr-color: equals the golden frame
  PASS    qr-dots: equals the golden frame
  PASS    qr-rounded: equals the golden frame
  PASS    qr-gradient: equals the golden frame
  PASS    qr-logo: equals the golden frame
  RUN     qrcode-vga.elf: 6 frame(s), cycles=14208062 instret=5652056
  PASS    qr-classic: does not decode, as it must (read: '')
  PASS    qr-color: does not decode, as it must (read: '')
  PASS    qr-dots: does not decode, as it must (read: '')
  PASS    qr-rounded: does not decode, as it must (read: '')
  PASS    qr-gradient: does not decode, as it must (read: '')
  PASS    qr-logo: does not decode, as it must (read: '')
  OK      check-qr
  RUN     console on PUTC: exit 5, cycles=16477787 instret=7531539
  PASS    console on PUTC: the session printed the expected text (239 lines)
  RUN     console on the UART: exit 5, cycles=17164906 instret=7915387
  PASS    console on the UART: the session printed the expected text (239 lines)
  PASS    qr-classic: decodes to https://github.com/sysprog21/ca2026-mycpu
  PASS    qr-logo-text: decodes to sysprog21
  PASS    qr-classic: equals the golden frame
  PASS    nyancat-1: equals the golden frame
  OK      check-shell
```

### `make lint`

```
  LINT     /home/nq6144036/computer_architecture/hw3/ca2026-mycpu/build/t5-forward/gen/SimTop.sv
  LINT     /home/nq6144036/computer_architecture/hw3/ca2026-mycpu/build/t5-forward/gen/SimTop.sv: no warnings
```
