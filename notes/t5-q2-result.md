## Q2 measurement

Prediction commit: 058afd2 (pushed before the run)

Command (at the top of the repository):

```
make -C 5-soc bench-one RAM_WAIT=2 BENCH_OUT=../build/t5-q2.csv
```

qrcode-table-H, `rv32im_zicsr`, Forward.

| Event | RAM_WAIT=0 | Prediction | RAM_WAIT=2 measured |
|-------|------------|------------|---------------------|
| CPI (program's region) | 1.839 | 3.39| 3.662 |
| hpm_cycles | 1882120 | 3471774| 3746523 |
| hpm_instret | 1023214 | -| 1023214 |
| hpm1 (divider busy) | 176936 | -| 176936 |
| hpm2 (taken branch or jump) | 134044 | -| 134044 |
| hpm4 (load-use stall) | 68949 | -| 68949 |
| hpm5 (flush bubble) | 268088 | -| 268088 |
| hpm6 (I-side wait) | 134044 | -| 1576771 |
| hpm7 (D-side wait) | 210855 | -| 632565 |
| hpm8 (other) | 34 | -| 0 |

Partition identity: 3746523 - 1023214 = 2723309 = 176936 + 68949 + 268088 + 1576771 + 632565 + 0

Model: 3 x (1023214 + 134044) = 3471774 cycles. Measured: 3746523, 274749 more.

### Event by event

- hpm7 = 632565 = 3 x 210855 (loads + stores): Every time a load or store waits 3 cycles.
- hpm6: 134044 -> 1576771: Every instruction fetch waits 3 cycles. But when a load or store happens, the cycle waited will be counted to hpm7, so it is less than 2 * instret.
- hpm1, hpm4, hpm5 unchanged: The architecture of the core its own does not change, so these benchmark do not change.
- hpm8: 34 -> 0: hpm8 comes from serialization bubbles, but right now they are coverd by wait cycles of instruction fetch.

### Difference from the prediction

The division (hpm1 176936) is not hidden. The load-use stall (hpm4 68949) is also not hidden. The remaining 28864 cycles is possibly because there are continuous load-use, the wait cycles of instruction fetch and the queue cannot cover the stalls caused by continuous load-use.

### Waveform: one fetch and one load

Trace (cycles 22600 to 22700, stamp `pred=T5.Q2@058afd2f5d`):

```
make -C 5-soc sim RAM_WAIT=2 MAX_CYCLES=22700 ELF=../build/sw/mycpu/rv32im_zicsr/qrcode.elf
SIM_ARGS="+trace=qrcode-ram2.fst +trace-start=22600"
```

(The screenshots are in hackmd)

At cycle 22619, `ARVALID` and `ARREADY` of IF stage were high at the same time, which means that they handshaked successfully. Before the reply happens, AXI bus do not handshake and establish another channel. `RVALID` was high at cycle 22622, which means it got the value in address `0x800000c8`, then it was able to send request again.

At cycle 22626, `ARVALID` and `ARREADY` of MEM stage were high at the same time, which means that they handshaked successfully. `RVALID` was high at cycle 22629, which means it got the value in address `0x803fff80`, then it was able to send request again.
