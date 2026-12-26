# T5 benchmark report

The complete `t5.csv` tables quoted in the HackMD note.

## Benchmark report

`../build/bench/t5.csv` from `make bench`: 60 rows (10 workloads x 3 variants x 2 builds). `hpm_instret` equals T4's in every row; the partition identity `hpm_cycles - hpm_instret = hpm1 + hpm4 + hpm5 + hpm6 + hpm7 + hpm8` holds in every row (checked).

### Stall

Program counts (20 rows):

| arch | benchmark | cycles | instret | cpi | score |
|---|---|---|---|---|---|
| rv32i_zicsr | dhrystone | 592545 | 244520 | 2.423 | 480 |
| rv32i_zicsr | duremark | 4265194 | 1909832 | 2.233 | 4689 |
| rv32i_zicsr | qrcode-table-L | 2220584 | 1071305 | 2.073 | - |
| rv32i_zicsr | qrcode-table-M | 2200430 | 1061124 | 2.074 | - |
| rv32i_zicsr | qrcode-table-Q | 3005499 | 1455942 | 2.064 | - |
| rv32i_zicsr | qrcode-table-H | 3869288 | 1881629 | 2.056 | - |
| rv32i_zicsr | qrcode-bitwise-L | 2350434 | 1136195 | 2.069 | - |
| rv32i_zicsr | qrcode-bitwise-M | 2414918 | 1170095 | 2.064 | - |
| rv32i_zicsr | qrcode-bitwise-Q | 3243625 | 1576474 | 2.058 | - |
| rv32i_zicsr | qrcode-bitwise-H | 4046511 | 1972502 | 2.051 | - |
| rv32im_zicsr | dhrystone | 588045 | 243020 | 2.420 | 483 |
| rv32im_zicsr | duremark | 2060586 | 921133 | 2.237 | 9705 |
| rv32im_zicsr | qrcode-table-L | 1489058 | 630122 | 2.363 | - |
| rv32im_zicsr | qrcode-table-M | 1505529 | 637716 | 2.361 | - |
| rv32im_zicsr | qrcode-table-Q | 1966182 | 825486 | 2.382 | - |
| rv32im_zicsr | qrcode-table-H | 2448302 | 1023198 | 2.393 | - |
| rv32im_zicsr | qrcode-bitwise-L | 1618911 | 695003 | 2.329 | - |
| rv32im_zicsr | qrcode-bitwise-M | 1720020 | 746678 | 2.304 | - |
| rv32im_zicsr | qrcode-bitwise-Q | 2204319 | 946013 | 2.330 | - |
| rv32im_zicsr | qrcode-bitwise-H | 2625553 | 1114075 | 2.357 | - |

Hardware counters between the markers (hpm1 divider busy, hpm2 taken branch or jump, hpm3 trap, hpm4 load-use stall, hpm5 flush bubble, hpm6 I-side wait, hpm7 D-side wait, hpm8 other):

| arch | benchmark | hpm_cycles | hpm_instret | hpm1 | hpm2 | hpm3 | hpm4 | hpm5 | hpm6 | hpm7 | hpm8 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| rv32i_zicsr | dhrystone | 592599 | 244541 | 0 | 43509 | 0 | 121000 | 87018 | 43509 | 96503 | 28 |
| rv32i_zicsr | duremark | 4265479 | 1909846 | 0 | 396716 | 0 | 832878 | 793432 | 396716 | 332555 | 52 |
| rv32i_zicsr | qrcode-table-L | 2220608 | 1071321 | 0 | 194121 | 0 | 439799 | 388242 | 194121 | 127091 | 34 |
| rv32i_zicsr | qrcode-table-M | 2200454 | 1061140 | 0 | 189879 | 0 | 438621 | 379758 | 189879 | 131022 | 34 |
| rv32i_zicsr | qrcode-table-Q | 3005523 | 1455958 | 0 | 266083 | 0 | 583252 | 532166 | 266083 | 168030 | 34 |
| rv32i_zicsr | qrcode-table-H | 3869312 | 1881645 | 0 | 348306 | 0 | 737216 | 696612 | 348306 | 205499 | 34 |
| rv32i_zicsr | qrcode-bitwise-L | 2350458 | 1136211 | 0 | 204077 | 0 | 477553 | 408154 | 204077 | 124429 | 34 |
| rv32i_zicsr | qrcode-bitwise-M | 2414942 | 1170111 | 0 | 206324 | 0 | 498696 | 412648 | 206324 | 127129 | 34 |
| rv32i_zicsr | qrcode-bitwise-Q | 3243649 | 1576490 | 0 | 284323 | 0 | 650339 | 568646 | 284323 | 163817 | 34 |
| rv32i_zicsr | qrcode-bitwise-H | 4046535 | 1972518 | 0 | 361340 | 0 | 787825 | 722680 | 361340 | 202138 | 34 |
| rv32im_zicsr | dhrystone | 588099 | 243041 | 0 | 43509 | 0 | 118000 | 87018 | 43509 | 96503 | 28 |
| rv32im_zicsr | duremark | 2060871 | 921147 | 0 | 142033 | 0 | 383438 | 284066 | 142033 | 330135 | 52 |
| rv32im_zicsr | qrcode-table-L | 1489082 | 630138 | 92174 | 83410 | 0 | 386424 | 166820 | 83410 | 130082 | 34 |
| rv32im_zicsr | qrcode-table-M | 1505553 | 637732 | 92548 | 83770 | 0 | 390250 | 167540 | 83770 | 133679 | 34 |
| rv32im_zicsr | qrcode-table-Q | 1966206 | 825502 | 133824 | 108706 | 0 | 508756 | 217412 | 108706 | 171972 | 34 |
| rv32im_zicsr | qrcode-table-H | 2448326 | 1023214 | 176936 | 134044 | 0 | 635155 | 268088 | 134044 | 210855 | 34 |
| rv32im_zicsr | qrcode-bitwise-L | 1618935 | 695019 | 92173 | 93366 | 0 | 424208 | 186732 | 93366 | 127403 | 34 |
| rv32im_zicsr | qrcode-bitwise-M | 1720044 | 746694 | 92547 | 100215 | 0 | 450355 | 200430 | 100215 | 129769 | 34 |
| rv32im_zicsr | qrcode-bitwise-Q | 2204343 | 946029 | 133823 | 126946 | 0 | 575876 | 253892 | 126946 | 167743 | 34 |
| rv32im_zicsr | qrcode-bitwise-H | 2625577 | 1114091 | 176935 | 147078 | 0 | 685803 | 294156 | 147078 | 207480 | 34 |

### Forward

Program counts (20 rows):

| arch | benchmark | cycles | instret | cpi | score |
|---|---|---|---|---|---|
| rv32i_zicsr | dhrystone | 483045 | 244520 | 1.975 | 589 |
| rv32i_zicsr | duremark | 3491741 | 1909832 | 1.828 | 5727 |
| rv32i_zicsr | qrcode-table-L | 1820626 | 1071305 | 1.699 | - |
| rv32i_zicsr | qrcode-table-M | 1801894 | 1061124 | 1.698 | - |
| rv32i_zicsr | qrcode-table-Q | 2473953 | 1455942 | 1.699 | - |
| rv32i_zicsr | qrcode-table-H | 3195015 | 1881629 | 1.698 | - |
| rv32i_zicsr | qrcode-bitwise-L | 1911762 | 1136195 | 1.683 | - |
| rv32i_zicsr | qrcode-bitwise-M | 1954786 | 1170095 | 1.671 | - |
| rv32i_zicsr | qrcode-bitwise-Q | 2643367 | 1576474 | 1.677 | - |
| rv32i_zicsr | qrcode-bitwise-H | 3320342 | 1972502 | 1.683 | - |
| rv32im_zicsr | dhrystone | 481545 | 243020 | 1.982 | 590 |
| rv32im_zicsr | duremark | 1736373 | 921133 | 1.885 | 11518 |
| rv32im_zicsr | qrcode-table-L | 1145968 | 630122 | 1.819 | - |
| rv32im_zicsr | qrcode-table-M | 1158504 | 637716 | 1.817 | - |
| rv32im_zicsr | qrcode-table-Q | 1513644 | 825486 | 1.834 | - |
| rv32im_zicsr | qrcode-table-H | 1882096 | 1023198 | 1.839 | - |
| rv32im_zicsr | qrcode-bitwise-L | 1237076 | 695003 | 1.780 | - |
| rv32im_zicsr | qrcode-bitwise-M | 1311368 | 746678 | 1.756 | - |
| rv32im_zicsr | qrcode-bitwise-Q | 1683035 | 946013 | 1.779 | - |
| rv32im_zicsr | qrcode-bitwise-H | 2007411 | 1114075 | 1.802 | - |

Hardware counters between the markers (hpm1 divider busy, hpm2 taken branch or jump, hpm3 trap, hpm4 load-use stall, hpm5 flush bubble, hpm6 I-side wait, hpm7 D-side wait, hpm8 other):

| arch | benchmark | hpm_cycles | hpm_instret | hpm1 | hpm2 | hpm3 | hpm4 | hpm5 | hpm6 | hpm7 | hpm8 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| rv32i_zicsr | dhrystone | 483099 | 244541 | 0 | 43509 | 0 | 11500 | 87018 | 43509 | 96503 | 28 |
| rv32i_zicsr | duremark | 3491984 | 1909846 | 0 | 396716 | 0 | 59383 | 793432 | 396716 | 332555 | 52 |
| rv32i_zicsr | qrcode-table-L | 1820650 | 1071321 | 0 | 194121 | 0 | 39841 | 388242 | 194121 | 127091 | 34 |
| rv32i_zicsr | qrcode-table-M | 1801918 | 1061140 | 0 | 189879 | 0 | 40085 | 379758 | 189879 | 131022 | 34 |
| rv32i_zicsr | qrcode-table-Q | 2473977 | 1455958 | 0 | 266083 | 0 | 51706 | 532166 | 266083 | 168030 | 34 |
| rv32i_zicsr | qrcode-table-H | 3195039 | 1881645 | 0 | 348306 | 0 | 62943 | 696612 | 348306 | 205499 | 34 |
| rv32i_zicsr | qrcode-bitwise-L | 1911786 | 1136211 | 0 | 204077 | 0 | 38881 | 408154 | 204077 | 124429 | 34 |
| rv32i_zicsr | qrcode-bitwise-M | 1954810 | 1170111 | 0 | 206324 | 0 | 38564 | 412648 | 206324 | 127129 | 34 |
| rv32i_zicsr | qrcode-bitwise-Q | 2643391 | 1576490 | 0 | 284323 | 0 | 50081 | 568646 | 284323 | 163817 | 34 |
| rv32i_zicsr | qrcode-bitwise-H | 3320366 | 1972518 | 0 | 361340 | 0 | 61656 | 722680 | 361340 | 202138 | 34 |
| rv32im_zicsr | dhrystone | 481599 | 243041 | 0 | 43509 | 0 | 11500 | 87018 | 43509 | 96503 | 28 |
| rv32im_zicsr | duremark | 1736616 | 921147 | 0 | 142033 | 0 | 59183 | 284066 | 142033 | 330135 | 52 |
| rv32im_zicsr | qrcode-table-L | 1145992 | 630138 | 92174 | 83410 | 0 | 43334 | 166820 | 83410 | 130082 | 34 |
| rv32im_zicsr | qrcode-table-M | 1158528 | 637732 | 92548 | 83770 | 0 | 43225 | 167540 | 83770 | 133679 | 34 |
| rv32im_zicsr | qrcode-table-Q | 1513668 | 825502 | 133824 | 108706 | 0 | 56218 | 217412 | 108706 | 171972 | 34 |
| rv32im_zicsr | qrcode-table-H | 1882120 | 1023214 | 176936 | 134044 | 0 | 68949 | 268088 | 134044 | 210855 | 34 |
| rv32im_zicsr | qrcode-bitwise-L | 1237100 | 695019 | 92173 | 93366 | 0 | 42373 | 186732 | 93366 | 127403 | 34 |
| rv32im_zicsr | qrcode-bitwise-M | 1311392 | 746694 | 92547 | 100215 | 0 | 41703 | 200430 | 100215 | 129769 | 34 |
| rv32im_zicsr | qrcode-bitwise-Q | 1683059 | 946029 | 133823 | 126946 | 0 | 54592 | 253892 | 126946 | 167743 | 34 |
| rv32im_zicsr | qrcode-bitwise-H | 2007435 | 1114091 | 176935 | 147078 | 0 | 67661 | 294156 | 147078 | 207480 | 34 |

### EarlyBranch

Program counts (20 rows):

| arch | benchmark | cycles | instret | cpi | score |
|---|---|---|---|---|---|
| rv32i_zicsr | dhrystone | 442542 | 244520 | 1.810 | 643 |
| rv32i_zicsr | duremark | 3353664 | 1909832 | 1.756 | 5963 |
| rv32i_zicsr | qrcode-table-L | 1683218 | 1071305 | 1.571 | - |
| rv32i_zicsr | qrcode-table-M | 1668093 | 1061124 | 1.572 | - |
| rv32i_zicsr | qrcode-table-Q | 2282851 | 1455942 | 1.568 | - |
| rv32i_zicsr | qrcode-table-H | 2942240 | 1881629 | 1.564 | - |
| rv32i_zicsr | qrcode-bitwise-L | 1763532 | 1136195 | 1.552 | - |
| rv32i_zicsr | qrcode-bitwise-M | 1802881 | 1170095 | 1.541 | - |
| rv32i_zicsr | qrcode-bitwise-Q | 2432276 | 1576474 | 1.543 | - |
| rv32i_zicsr | qrcode-bitwise-H | 3053224 | 1972502 | 1.548 | - |
| rv32im_zicsr | dhrystone | 441042 | 243020 | 1.815 | 645 |
| rv32im_zicsr | duremark | 1686780 | 921133 | 1.831 | 11856 |
| rv32im_zicsr | qrcode-table-L | 1117811 | 630122 | 1.774 | - |
| rv32im_zicsr | qrcode-table-M | 1130118 | 637716 | 1.772 | - |
| rv32im_zicsr | qrcode-table-Q | 1478932 | 825486 | 1.792 | - |
| rv32im_zicsr | qrcode-table-H | 1842356 | 1023198 | 1.801 | - |
| rv32im_zicsr | qrcode-bitwise-L | 1198092 | 695003 | 1.724 | - |
| rv32im_zicsr | qrcode-bitwise-M | 1264873 | 746678 | 1.694 | - |
| rv32im_zicsr | qrcode-bitwise-Q | 1628329 | 946013 | 1.721 | - |
| rv32im_zicsr | qrcode-bitwise-H | 1953323 | 1114075 | 1.753 | - |

Hardware counters between the markers (hpm1 divider busy, hpm2 taken branch or jump, hpm3 trap, hpm4 load-use stall, hpm5 flush bubble, hpm6 I-side wait, hpm7 D-side wait, hpm8 other):

| arch | benchmark | hpm_cycles | hpm_instret | hpm1 | hpm2 | hpm3 | hpm4 | hpm5 | hpm6 | hpm7 | hpm8 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| rv32i_zicsr | dhrystone | 442590 | 244541 | 0 | 43509 | 0 | 35000 | 23009 | 43509 | 96503 | 28 |
| rv32i_zicsr | duremark | 3353885 | 1909846 | 0 | 396716 | 0 | 327609 | 387101 | 396716 | 332555 | 58 |
| rv32i_zicsr | qrcode-table-L | 1683240 | 1071321 | 0 | 194121 | 0 | 100752 | 189921 | 194121 | 127091 | 34 |
| rv32i_zicsr | qrcode-table-M | 1668115 | 1061140 | 0 | 189879 | 0 | 100690 | 185350 | 189879 | 131022 | 34 |
| rv32i_zicsr | qrcode-table-Q | 2282873 | 1455958 | 0 | 266083 | 0 | 131532 | 261236 | 266083 | 168030 | 34 |
| rv32i_zicsr | qrcode-table-H | 2942262 | 1881645 | 0 | 348306 | 0 | 163435 | 343343 | 348306 | 205499 | 34 |
| rv32i_zicsr | qrcode-bitwise-L | 1763554 | 1136211 | 0 | 204077 | 0 | 99792 | 199011 | 204077 | 124429 | 34 |
| rv32i_zicsr | qrcode-bitwise-M | 1802903 | 1170111 | 0 | 206324 | 0 | 99169 | 200136 | 206324 | 127129 | 34 |
| rv32i_zicsr | qrcode-bitwise-Q | 2432298 | 1576490 | 0 | 284323 | 0 | 129907 | 277727 | 284323 | 163817 | 34 |
| rv32i_zicsr | qrcode-bitwise-H | 3053246 | 1972518 | 0 | 361340 | 0 | 162148 | 355068 | 361340 | 202138 | 34 |
| rv32im_zicsr | dhrystone | 441090 | 243041 | 0 | 43509 | 0 | 35000 | 23009 | 43509 | 96503 | 28 |
| rv32im_zicsr | duremark | 1687001 | 921147 | 0 | 142033 | 0 | 163009 | 130619 | 142033 | 330135 | 58 |
| rv32im_zicsr | qrcode-table-L | 1117833 | 630138 | 92174 | 83410 | 0 | 106436 | 75559 | 83410 | 130082 | 34 |
| rv32im_zicsr | qrcode-table-M | 1130140 | 637732 | 92548 | 83770 | 0 | 106402 | 75975 | 83770 | 133679 | 34 |
| rv32im_zicsr | qrcode-table-Q | 1478954 | 825502 | 133824 | 108706 | 0 | 139760 | 99156 | 108706 | 171972 | 34 |
| rv32im_zicsr | qrcode-table-H | 1842378 | 1023214 | 176936 | 134044 | 0 | 174400 | 122895 | 134044 | 210855 | 34 |
| rv32im_zicsr | qrcode-bitwise-L | 1198114 | 695019 | 92173 | 93366 | 0 | 105467 | 84652 | 93366 | 127403 | 34 |
| rv32im_zicsr | qrcode-bitwise-M | 1264895 | 746694 | 92547 | 100215 | 0 | 104872 | 90764 | 100215 | 129769 | 34 |
| rv32im_zicsr | qrcode-bitwise-Q | 1628351 | 946029 | 133823 | 126946 | 0 | 138126 | 115650 | 126946 | 167743 | 34 |
| rv32im_zicsr | qrcode-bitwise-H | 1953345 | 1114091 | 176935 | 147078 | 0 | 173104 | 134623 | 147078 | 207480 | 34 |
