# cpu8

An 8-bit CPU I built in Verilog to learn how computers work from the gates up. It runs in simulation.

It has 16 bytes of memory, one main register (`a`), and 10 instructions. Every instruction takes two clock cycles: one to **fetch** it from memory and one to **execute** it.

## The parts

| File | What it does |
|---|---|
| `src/alu.v` | Adds and subtracts 8-bit numbers, and reports carry and zero |
| `src/ram16x8.v` | 16 bytes of memory for the program and its data |
| `src/register8.v` | Stores 8 bits when `load` is on |
| `src/counter4.v` | A 4-bit counter with reset, load and increment |
| `src/cpu.v` | The top level: connects the ALU and RAM, and runs the instructions |

`register8` and `counter4` were the building blocks I made first. `cpu.v` has its own `a` and `pc` registers, so it doesn't use them directly.

## Instructions

The first 4 bits of a byte say what to do. The last 4 bits are a memory address or a small number.

| Code | Name | What it does |
|---|---|---|
| `1x` | LDA | Load memory `x` into `a` |
| `2x` | ADD | Add memory `x` to `a` |
| `3x` | SUB | Subtract memory `x` from `a` |
| `4x` | STA | Store `a` in memory `x` |
| `5x` | LDI | Put the number `x` in `a` |
| `6x` | JMP | Jump to address `x` |
| `7x` | JNB | Jump to `x` if the last subtraction didn't borrow |
| `8x` | JZ | Jump to `x` if the last ADD or SUB gave zero |
| `E0` | OUT | Show `a` on the output |
| `F0` | HLT | Stop |

## Example: 7 × 6

The CPU can't multiply, so the program adds 7 to itself 6 times.

| Address | Byte | Meaning |
|---|---|---|
| 0 | `1D` | load the total |
| 1 | `2E` | add 7 |
| 2 | `4D` | save the total |
| 3 | `1F` | load the count |
| 4 | `3C` | take away 1 |
| 5 | `4F` | save the count |
| 6 | `88` | if it's zero, go to 8 |
| 7 | `60` | go back to 0 |
| 8 | `1D` | load the total |
| 9 | `E0` | show it |
| 10 | `F0` | stop |
| 12 to 15 | `01 00 07 06` | 1, total, 7, count |

It outputs **42**.

## What I had help with

I wrote the ALU, register, counter and RAM. I finished the top level, `cpu.v`, with AI help, and I used AI to draft this README.

## Next

- Tests in Python with cocotb
- More than 16 bytes of memory
