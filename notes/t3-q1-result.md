1. Setup

    - `irqdiv` is copied from `irqtrap`
    - PERIOD in `irqdiv` is still 1500, and the division added to `irqdiv` is shown below.
        ```
        x = x / (114 * (i + 1));
        ```
    `114` was chosen randomly, and the multiplication of `(i + 1)` was because if x was divided by a pure constant, the compiler would optimize the division to multiplication since division costed more cycles to calculate. The  `+ 1` term was to eliminate the situation of divided by zero.
    - The `checksum` loop in `.dis`:
        ```
        8000022c:  02a787b3   mul    a5,a5,a0         # x = x * 1103515245
        80000230:  01b5d693   srli   a3,a1,0x1b       # sum >> 27
        80000234:  00559593   slli   a1,a1,0x5        # sum << 5
        80000238:  00d585b3   add    a1,a1,a3         # rotate
        8000023c:  010787b3   add    a5,a5,a6         # x = ... + 12345
        80000240:  02e7d7b3   divu   a5,a5,a4         # x = x / (114 * (i + 1))
        80000244:  07270713   addi   a4,a4,114        # next divisor
        80000248:  0097d693   srli   a3,a5,0x9        # x >> 9
        8000024c:  00b6c5b3   xor    a1,a3,a1         # sum ^= ...
        80000250:  fcc71ee3   bne    a4,a2,8000022c   # branch
        ```
    - The commands that execute `irqdiv` are `make -C software irqdiv ARCH=rv32im_zicsr` (compile) and `make -C 3-csr-trap sim ELF=../build/sw/mycpu/rv32im_zicsr/irqdiv.elf SIM_ARGS="+retire-log=irqdiv.log"` (execute).

2. Comparison with Prediction

    | item | predicted | measured | source |
    |------|-----------|----------|--------|
    | k0 (cycle of the first read of `mtime`) | 55| 54 | bundle: cycle 54 loads `0x0200bff8`, value 54 |
    | `mtimecmp` | 1555| 1554 (`0x612`) | bundle: cycle 64 stores `0x02004000` |
    | L0           |      55    | 80               |                                      |
    | I1 (cycle of the first interrupt) | 1555| 1554 | `irqdiv-events.txt` |
    | offset = I1 - L0 | 1500| 1474 | |
    | iteration (from 0) | 34| 33 (1474 = 33 x 44 + 22) | |
    | position in the iteration | 4| 22 | |
    | instruction preceded | `80000238:  00d585b3   add    a1,a1,a3`| `80000240 divu a5,a5,a4` | positions 5 to 39 are the `divu` |
    | cycles of the division lost | | 17 (= 22 - 5) | the `divu` started in cycle 1537 |
    | cycles of the division after the `mret` | | 35 (cycles 1623 to 1657) | |

    The first difference came from k0. The actual value of k0 was 54 instead of 55. 55 was from `irqtrap` which used 4 registers: `ra`, `s0`, `s1`, and `s2`. While `irqdiv` used 3 registers only: `ra`, `s0`, and `s1`.

    The second difference was L0. My prediction was 55, while the actual value was 80. The instructions between accessing `mtime` and `mul` was 26, and I didn't consider that.

    Since those prediction were wrong, the interrupted instruction in `checksum` was also different. My prediction was `add`, while the actual interrupted instruction was `divu`.

    If a division was interrupted, the cycle it could lost would be the used cycles in a division.

3. The source of measured values

    cycles - instret = 140634 - 34550 = 106084

    | event | count | cycles each | total | source |
    |-------|-------|-------------|-------|--------|
    | traps | 8 | 1 | 8 | the 8 interrupts |
    | completed divisions in `checksum` | 3000 | 34 | 102000 | 3000 records of the `divu` at `80000240`; 35 - 1 (the cycle it retires) |
    | interrupted divisions (cycles lost) | 6 | 17, 18, 18, 18, 18, 18 | 107 | `irqdiv-events.txt` |
    | divisions outside `checksum` | 30 | 34 | 1020 | `remu` at `80000c78` x 15 and `divu` at `80000c90` x 15, in `format.constprop.0` (`printf`) |
    | WFI wait 1 | 1 | - | 1484 | reached in cycle 134100, retired in cycle 135584 |
    | WFI wait 2 | 1 | - | 1465 | reached in cycle 135657, retired in cycle 137122 |
    | **sum** | | | **106084** | |

4. Three interruptions

    | interrupt | cycle `mtime` reached `mtimecmp` | instruction preceded | line in `irqdiv.log` |
    |-----------|----------------------------------|----------------------|----------------------|
    | 1 | 1554 | `80000240 divu a5,a5,a4` (a division in progress, 17 cycles lost) | 450 |
    | 2 | 3093 | `80000240 divu a5,a5,a4` (a division in progress, 18 cycles lost) | 883 |
    | 7 | 135586 | `800002e8 csrc mstatus,a2` (in the WFI loop) | 34409 |

      The records of the three interrupts:

    ```
    450:   pc=80000240 inst=00000000 next=80000044 rd=0 val=00000000 mem=- csr=- trap=80000007:00000000 halt=0 mip=00000080
    883:   pc=80000240 inst=00000000 next=80000044 rd=0 val=00000000 mem=- csr=- trap=80000007:00000000 halt=0 mip=00000080
    34409: pc=800002e8 inst=00000000 next=80000044 rd=0 val=00000000 mem=- csr=- trap=80000007:00000000 halt=0 mip=00000080
    ```

    The 7-th interruption was on `csrc` instead of `wfi`. Because `MIE` is zero when `wfi` waits, and only `wfi` can retire when an interruption arrives. The interruption was accepted only when after `csrs mstatus` turned on MIE.
