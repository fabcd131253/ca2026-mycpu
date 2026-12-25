### Q1 measurement

Prediction commit: 1912206 (pushed before the run)

#### Command (in `4-pipeline/`):

```
make bench-one I_WAIT=4 D_WAIT=4 VARIANT=Forward BENCH_OUT=../build/q1.csv
```

Dhrystone, `rv32im_zicsr`, `Forward`.

#### Predicted items:

| Item | Base (README) | Prediction | Measured (I_WAIT=4, D_WAIT=4) |
|------|---------------|------------|-------------------------------|
| cycles | 341539 | 560048 | 909064 |
| CPI | 1.405 | 2.3 | 3.741 |
| hpm6 (I-side wait) | 0 | 174036 | 181539 |
| hpm7 (D-side wait) | 0 | 386012 | 386012 |

I forgot to add the base cycles to the prediction, so 560048 was got from 174036 + 386012, thus the CPI was wrong.

Also, hpm6 is different since I did not consider the straight-line code. The predicted hpm6 is less 7503 cycles than the measured hpm6.

The prediction of hpm7 is presicely correct.

The increased part of CPI was from the data wait and the instruction wait.

#### Other counts of the same run (not predicted):

| Item | Base (README) | Measured (I_WAIT=4, D_WAIT=4) |
|------|---------------|-------------------------------|
| instret | 243020 | 243020 |
| score (DMIPS/MHz x 1000) | 833 | 313 |
| hpm2 (taken branch or jump) | 43509 | 43509 |
| hpm4 (load-use stall) | 11500 | 11500 |
| hpm5 (flush bubble) | 87018 | 87018 |
| hpm8 (other) | 28 | 28 |

Data accesses in the measured region (default run, no wait states): 96503
(58000 loads, 38503 stores, all to RAM).

| Event | Split |
|-------|-------|
| hpm7 | 96503 x 4 = 386012 |
| hpm6 | 43509 x 4 = 174036 from redirects, plus 7503 on straight-line code |

Partition identity (hpm region):
909138 - 243041 = 666097 = 0 + 11500 + 87018 + 181539 + 386012 + 28
