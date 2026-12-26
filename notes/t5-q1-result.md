## Q1 measurement

Prediction commit: 9c18057 (pushed before the runs)

Commands (at the top of the repository):

```
make -C 5-soc bench-one VARIANT=Forward BENCH_OUT=../build/t5-q1-forward.csv
make -C 5-soc bench-one VARIANT=Stall   BENCH_OUT=../build/t5-q1-stall.csv
```

Dhrystone, `rv32im_zicsr`, hpm region (`hpm_*` columns).

### Forward (my variant)

| Event | T4 (t4.csv) | Prediction | T5 measured |
|-------|-------------|------------|-------------|
| hpm_cycles | 341587 | 481599 | 481599 |
| hpm_instret | 243041 | N/A | 243041 |
| hpm2 (taken branch or jump) | 43509 | 43509 | 43509 |
| hpm4 (load-use stall) | 11500 | 11500 | 11500 |
| hpm5 (flush bubble) | 87018 | 87018 | 87018 |
| hpm6 (I-side wait) | 0 | 43509 | 43509 |
| hpm7 (D-side wait) | 0 | 96503 | 96503 |
| hpm8 (other) | 28 | 28 | 28 |

Program's own region: cycles 341539 -> 481545, CPI 1.405 -> 1.982.

### Stall (the other variant, not predicted)

| Event | T4 (t4.csv) | T5 measured | Difference |
|-------|-------------|-------------|------------|
| hpm_cycles | 449587 | 588099 | +138512 |
| hpm_instret | 243041 | 243041 | 0 |
| hpm2 (taken branch or jump) | 43509 | 43509 | 0 |
| hpm4 (load-use stall) | 119500 | 118000 | -1500 |
| hpm5 (flush bubble) | 87018 | 87018 | 0 |
| hpm6 (I-side wait) | 0 | 43509 | +43509 |
| hpm7 (D-side wait) | 0 | 96503 | +96503 |
| hpm8 (other) | 28 | 28 | 0 |

Program's own region: cycles 449539 -> 588045, CPI 1.850 -> 2.420.

The same rule as for Forward (one extra cycle per load, store and redirect) gives
449587 + 43509 + 96503 = 589599; the measurement is 1500 cycles fewer, all of it in hpm4.

On T5, because the waiting cycles of bus and the hazard stall overlaps, hpm4 of T5 is less 1500 than T4's.

### Comparison

All prediction of forward variant are precisely the same with measured values. It verified that every load and store cost one more D-side wait, and every redirection cost one more I-side wait, on T5.

### The empty IF slot of the README waveform

The empty IF slot in cycle 7 of the T5 panel did not make any increment in benchmark, even in hpm6. The conclusion is that the slot did not result in any loss of cycles. It is because there are still more than one instructions in fetch queue.
