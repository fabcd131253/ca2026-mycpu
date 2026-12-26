## Q3 measurement

Prediction commit: 1473d14 (pushed before the runs)

Program `software/programs/storeq3/main.S` (MANIFEST: `storeq3 vga T5`), Forward, 100 iterations of each loop:

```
8000006c  loop_dev: sw   t1, 0(t2)     # t2 = 0x20000040, VGA PALETTE[0]
80000070            addi t4, t4, -1
80000074            nop
80000078            nop
8000007c            bnez t4, loop_dev
80000080  loop_ram: sw   t1, 0(t3)     # t3 = cell, a word in RAM
80000084            addi t5, t5, -1
80000088            nop
8000008c            nop
80000090            bnez t5, loop_ram
```

Commands (in `5-soc/`):

```
make sim ELF=../build/sw/mycpu/rv32im_zicsr/storeq3.elf SIM_ARGS="+retire-log=storeq3.log"
make obs PROG=storeq3 OBS_START=557 OBS_CYCLES=12
make sim ELF=../build/sw/mycpu/rv32im_zicsr/storeq3.elf SIM_ARGS="+trace=storeq3.fst +trace-start=550"
```

Cycles per iteration = the cycles between two consecutive records of the loop's `sw` (99 per loop, all equal).

| Loop | Prediction | Measured cycles per iteration | Retire log per iteration |
|------|------------|-------------------------------|--------------------------|
| VGA (PALETTE[0]) | 10| 10 | 5 records, `idle 5` |
| RAM | 9| 9 | 5 records, `idle 4` |

### The difference: MemPortSlave and the crossbar

`MemPortSlave` receives AW and W to its buffer, then sends them to VGA at the next cycle. `crossbar` do not increase the cycles because it is a combinational logic.

### One VGA store, cycle by cycle (iteration 50)

(The screenshots are in hackmd)

| Cycle (mcycle) | MEM | AWVALID / AWREADY | WVALID / WREADY | BVALID / BREADY |
|----------------|-----|-------------------|-----------------|-----------------|
| 561 | sw | 1 / 1 | 1 / 1 | 0 / 1 |
| 562 | sw | 0 / 0 | 0 / 0 | 0 / 1 |
| 563 | sw (commits) | 0 / 0 | 0 / 0 | 1 / 1 |

At cycle 561, `AWVALID`, `AWREADY`, `WVALID`, and `WREADY` were all high, which means that the data was sent to `MemPortSlave`.

At cycle 562, all valid and ready were all low, but `shell_3.io_device_req_valid = 1`. It means `MemPortSlave` sent the request to VGA, and VGA wrote `palette` at this cycle.

At cycle 563, `BVALID` and `BREADY` (`BREADY` is always high) were high. It was from `MemPortSlave`. `sw` was committed at this cycle.
