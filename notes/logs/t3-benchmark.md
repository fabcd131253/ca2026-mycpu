# T3 benchmark report

The complete `t3.csv` tables quoted in the HackMD note.

## Benchmark report

`../build/bench/t3.csv` from `make bench`: 30 rows (10 workloads x 3 configurations). Events 3 to 7 are 0 in every row. In every row, `hpm_cycles - hpm_instret = hpm1 + hpm4 + hpm5 + hpm6 + hpm7 + hpm8`.

| variant | arch | benchmark | cycles | instret | cpi | score | hpm_cycles | hpm_instret | hpm1 | hpm2 | hpm8 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| div34 | rv32i_zicsr | dhrystone | 244521 | 244520 | 1.000 | 1163 | 244541 | 244541 | 0 | 43509 | 0 |
| div34 | rv32i_zicsr | duremark | 1909733 | 1909832 | 1.000 | 10472 | 1909846 | 1909846 | 0 | 396716 | 0 |
| div34 | rv32i_zicsr | qrcode-table-L | 1071313 | 1071305 | 1.000 | - | 1071321 | 1071321 | 0 | 194121 | 0 |
| div34 | rv32i_zicsr | qrcode-table-M | 1061132 | 1061124 | 1.000 | - | 1061140 | 1061140 | 0 | 189879 | 0 |
| div34 | rv32i_zicsr | qrcode-table-Q | 1455950 | 1455942 | 1.000 | - | 1455958 | 1455958 | 0 | 266083 | 0 |
| div34 | rv32i_zicsr | qrcode-table-H | 1881637 | 1881629 | 1.000 | - | 1881645 | 1881645 | 0 | 348306 | 0 |
| div34 | rv32i_zicsr | qrcode-bitwise-L | 1136203 | 1136195 | 1.000 | - | 1136211 | 1136211 | 0 | 204077 | 0 |
| div34 | rv32i_zicsr | qrcode-bitwise-M | 1170103 | 1170095 | 1.000 | - | 1170111 | 1170111 | 0 | 206324 | 0 |
| div34 | rv32i_zicsr | qrcode-bitwise-Q | 1576482 | 1576474 | 1.000 | - | 1576490 | 1576490 | 0 | 284323 | 0 |
| div34 | rv32i_zicsr | qrcode-bitwise-H | 1972510 | 1972502 | 1.000 | - | 1972518 | 1972518 | 0 | 361340 | 0 |
| div34 | rv32im_zicsr | dhrystone | 243021 | 243020 | 1.000 | 1170 | 243041 | 243041 | 0 | 43509 | 0 |
| div34 | rv32im_zicsr | duremark | 921034 | 921133 | 1.000 | 21714 | 921147 | 921147 | 0 | 142033 | 0 |
| div34 | rv32im_zicsr | qrcode-table-L | 722304 | 630122 | 1.146 | - | 722312 | 630138 | 92174 | 83410 | 0 |
| div34 | rv32im_zicsr | qrcode-table-M | 730272 | 637716 | 1.145 | - | 730280 | 637732 | 92548 | 83770 | 0 |
| div34 | rv32im_zicsr | qrcode-table-Q | 959318 | 825486 | 1.162 | - | 959326 | 825502 | 133824 | 108706 | 0 |
| div34 | rv32im_zicsr | qrcode-table-H | 1200142 | 1023198 | 1.173 | - | 1200150 | 1023214 | 176936 | 134044 | 0 |
| div34 | rv32im_zicsr | qrcode-bitwise-L | 787185 | 695003 | 1.133 | - | 787193 | 695019 | 92174 | 93366 | 0 |
| div34 | rv32im_zicsr | qrcode-bitwise-M | 839234 | 746678 | 1.124 | - | 839242 | 746694 | 92548 | 100215 | 0 |
| div34 | rv32im_zicsr | qrcode-bitwise-Q | 1079845 | 946013 | 1.141 | - | 1079853 | 946029 | 133824 | 126946 | 0 |
| div34 | rv32im_zicsr | qrcode-bitwise-H | 1291019 | 1114075 | 1.159 | - | 1291027 | 1114091 | 176936 | 147078 | 0 |
| div66 | rv32im_zicsr | dhrystone | 243021 | 243020 | 1.000 | 1170 | 243041 | 243041 | 0 | 43509 | 0 |
| div66 | rv32im_zicsr | duremark | 921034 | 921133 | 1.000 | 21714 | 921147 | 921147 | 0 | 142033 | 0 |
| div66 | rv32im_zicsr | qrcode-table-L | 809056 | 630122 | 1.284 | - | 809064 | 630138 | 178926 | 83410 | 0 |
| div66 | rv32im_zicsr | qrcode-table-M | 817376 | 637716 | 1.282 | - | 817384 | 637732 | 179652 | 83770 | 0 |
| div66 | rv32im_zicsr | qrcode-table-Q | 1085270 | 825486 | 1.315 | - | 1085278 | 825502 | 259776 | 108706 | 0 |
| div66 | rv32im_zicsr | qrcode-table-H | 1366670 | 1023198 | 1.336 | - | 1366678 | 1023214 | 343464 | 134044 | 0 |
| div66 | rv32im_zicsr | qrcode-bitwise-L | 873937 | 695003 | 1.257 | - | 873945 | 695019 | 178926 | 93366 | 0 |
| div66 | rv32im_zicsr | qrcode-bitwise-M | 926338 | 746678 | 1.241 | - | 926346 | 746694 | 179652 | 100215 | 0 |
| div66 | rv32im_zicsr | qrcode-bitwise-Q | 1205797 | 946013 | 1.275 | - | 1205805 | 946029 | 259776 | 126946 | 0 |
| div66 | rv32im_zicsr | qrcode-bitwise-H | 1457547 | 1114075 | 1.308 | - | 1457555 | 1114091 | 343464 | 147078 | 0 |
