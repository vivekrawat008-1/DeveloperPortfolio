# System Profile

## Hardware and OS Specifications

| Component | Specification |
|-----------|---------------|
| CPU Model | Intel(R) Core(TM) i5-8350U CPU @ 1.70GHz |
| CPU Cores | 8 (logical CPUs visible to WSL2) |
| Total RAM | 3.8 GiB |
| Available RAM | 3.3 GiB |
| Primary Storage | 1 TB virtual disk, reported as HDD (ROTA = 1) by the WSL2 virtual disk |
| Operating System | Ubuntu 26.04.1 LTS (running on WSL2) |
| Kernel Version | 6.18.58.1-microsoft-standard-WSL2 |

## Binary Number Representation

### Decimal 75 to binary (repeated division by 2)

    75 / 2 = 37 remainder 1
    37 / 2 = 18 remainder 1
    18 / 2 = 9  remainder 0
    9  / 2 = 4  remainder 1
    4  / 2 = 2  remainder 0
    2  / 2 = 1  remainder 0
    1  / 2 = 0  remainder 1

Reading the remainders from bottom to top gives **1001011**.

Check: 64 + 8 + 2 + 1 = 75

### Binary 110101 to decimal (positional weight method)

Weights from left to right: 32, 16, 8, 4, 2, 1

    (1 x 32) + (1 x 16) + (0 x 8) + (1 x 4) + (0 x 2) + (1 x 1)
    = 32 + 16 + 0 + 4 + 0 + 1
    = 53

### Why computers use binary

Computers use binary because their circuits have only two states, on and off, which are simple and reliable to build.
