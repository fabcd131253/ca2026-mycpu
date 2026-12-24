## Setup

1. Program and the Measurement Method

    The program is in `software/programs/perfq3`, copied from `perf`.

    It was the same measurement method with `perf`: put event n in `mhpmcounter<n + 2>`. Freeze `mcountinhibit = 0x7fd`, reset, start it, execute the function, then unfreeze.

2. The function
    ```
    static uint32_t work(void)
    {
        uint32_t acc = 0;

        uint32_t fault = 0;

        for (int i = 0; i < 31; i++) {
            data[i] = (uint32_t) i * 23u;
        }
        fault = data[63];

        for (int i = 1; i < 64; i++) {
            if (i == 1) {
                acc = fault;
            } else if (i == 2) {
                acc = 0;
            }
            uint32_t x = data[i];
            acc += x / (uint32_t) i;
            if (x & 1)
                acc ^= x % 97u;
            else
                acc += x >> 3;
        }
        return acc;
    }
    ```

    The first loop loads data into `data[]`, but only loads `[0]` to `[30]`. Then it picks `fault = data[63]`. I wrote is so was because I thought the memory is not initialized, and the core might throw a exception when executing it. The fact was that `data[]` was initialized to zeroes.
    On top of that, I added if condition in the second loop, assigning the valud of `fault` to `acc` when `i == 1`.

3. Measurement Section

    `work()` was inlined to `main`, so there was no `call` or `ret`.

    start:  `800000f0  csrw mcountinhibit,a5 (a5 = 0)`
    freeze: `800001bc  csrw mcountinhibit,a5 (a5 = 0x7fd)`

    `x % 97u` was optimized to a multiplication `mulhu` by compiler, so there is only one division in the loop.

4. Commands

    Compile: `make -C software perfq3 ARCH=rv32im_zicsr`
    Execute: `ake -C 3-csr-trap sim ELF=../build/sw/mycpu/rv32im_zicsr/perfq3.elf SIM_ARGS="+retire-log=perfq3.log"`

## Results of Measurement

1. Log

    ```
    perf: mcycle 3245
    perf: minstret 1103
    perf: event 1 (divider busy) 2142
    perf: event 2 (taken branch or jump) 185
    perf: event 3 (trap taken) 0
    perf: event 4 (load-use stall) 0
    perf: event 5 (flush bubble) 0
    perf: event 6 (I-side wait) 0
    perf: event 7 (D-side wait) 0
    perf: event 8 (other) 0
    partition: mcycle - minstret equals the sum of events 1, 4, 5, 6, 7, 8
    ```

2. The Non-Zero Values

    - `minstret` = 1103: The retired instructions in the section.
    - event 1 = 2142: Cycles waiting for the division. The second loop calls `divu` 63 times, 34 cycles each. 63 * 34 = 2142.
    - event 2 = 185: Branches counted.


## Partition Identity

| | value |
|---|-------|
| `mcycle - minstret` | 3245 - 1103 = 2142 |
| event 1 + 4 + 5 + 6 + 7 + 8 | 2142 + 0 + 0 + 0 + 0 + 0 = 2142 |

`mcycle` - `minstret` is the cycle counts without retire in the section.

The cycles with no retirement was fully from the division in `perfq3`, so it was all in event 1.

## The Prediction and Measurement of Event 2

| | predicted | measured |
|---|-----------|----------|
| event 2 | 185 | 185 |

The prediction is exact with the measured value.

## `nop` Experiment

`__asm__ volatile("nop");` was added before the freezing `CSRW(mcountinhibit, INHIBIT_ALL)`, so the `csrw` moved from `800001bc` to `800001c0` and one more instruction runs while the counters count.

| counter | without `nop` | with `nop` | difference |
|---------|---------------|------------|------------|
| `mcycle` | 3245 | 3246 | +1 |
| `minstret` | 1103 | 1104 | +1 |
| event 1 | 2142 | 2142 | 0 |
| event 2 | 185 | 185 | 0 |
| events 3 to 8 | 0 | 0 | 0 |

`mcycle` + 1 was because `nop` costed 1 cycle.
`minstret` + 1 was because `nop` actually retired.
event 1 remained because `nop` was not a division.
event 2 remained because `nop` was not a branch/jump.
event 3 remained because there was no trap and wait.
`mcycle` - `minstret` = 2142, the partition still holds.
