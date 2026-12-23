# Assignment 2: Register and Memory Operations Analyzer

**Repository:** `assignment2-register-analyzer`  
**Source File:** `src/register_analyzer.asm`  
**Environment:** NASM x86-64, SASM IDE

---

## A. Project Overview

This program demonstrates x86-64 register organization, addressing modes, processor flags, and bitwise operations. It is written in NASM syntax and verified in the SASM debugger.

**Implemented functionality:**
- Register assignments across 64/32/16/8-bit sizes
- Register relationship experiment (RAX/EAX/AX/AH/AL)
- Register, immediate, direct, indirect, based-indexed, and displacement addressing
- ZF, CF, SF, OF flag experiments
- AND, OR, XOR, NOT operations with results stored in memory

---

## B. Register Organization

### General-Purpose Registers

| 64-bit | 32-bit | 16-bit | 8-bit High | 8-bit Low |
|--------|--------|--------|------------|-----------|
| RAX | EAX | AX | AH | AL |
| RBX | EBX | BX | BH | BL |
| RCX | ECX | CX | CH | CL |
| RDX | EDX | DX | DH | DL |

### RAX Modification Experiment

| Step | Instruction | RAX Value |
|------|-------------|-----------|
| 1 | `mov rax, 0x123456789ABCDEF0` | `0x123456789ABCDEF0` |
| 2 | `mov al, 0x55` | `0x123456789ABCDE55` |
| 3 | `mov ax, 0x1122` | `0x123456789ABC1122` |
| 4 | `mov eax, 0xAABBCCDD` | `0x00000000AABBCCDD` |

**Why EAX clears upper 32 bits:** Writing to a 32-bit register zero-extends into the full 64-bit register in x86-64. This avoids partial-register dependencies.

### Special-Purpose Registers

| Register | Purpose |
|----------|---------|
| RIP | Address of next instruction |
| RFLAGS | Status flags (ZF, CF, SF, OF) |
| RSP | Top of stack |
| RBP | Stack frame base |
| CS/DS/SS/ES | Segment registers (not modified in 64-bit mode) |

**General-purpose:** RAX, RBX, RCX, RDX — calculations and data movement.  
**Special-purpose:** RIP, RFLAGS, RSP, RBP — program flow, flags, stack.

**RIP behavior:** Increments by instruction length after each instruction; jumps/calls overwrite it.

---

## C. Addressing Modes

### Register and Immediate Addressing

| Instruction | Mode | Source | Destination |
|-------------|------|--------|-------------|
| `mov rax, rbx` | Register | RBX | RAX |
| `mov rcx, 100` | Immediate | 100 | RCX |
| `mov rdx, 0x1234` | Immediate | 0x1234 | RDX |

Register addressing copies between registers; immediate addressing uses a constant embedded in the instruction.

### Memory Addressing (`numbers dq 10, 20, 30, 40, 50`)

Each element is 8 bytes. Effective address = `Base + Index × Scale + Displacement`.

| Mode | Instruction | Address | Value |
|------|-------------|---------|-------|
| Direct | `mov rax, [numbers]` | numbers+0 | 10 |
| Indirect | `lea rbx,[numbers]` / `mov rax,[rbx]` | RBX | 10 |
| Based-Indexed | `mov rcx,2` / `mov rax,[rbx+rcx*8]` | numbers+16 | 30 |
| Displacement | `mov rax,[rbx+8]` | numbers+8 | 20 |
| Indexed | `mov rcx,4` / `mov rax,[rbx+rcx*8]` | numbers+32 | 50 |

**Base** = array start (RBX), **Index** = element number (RCX), **Scale** = element size (8), **Displacement** = fixed byte offset.

*Screenshots: `docs/screenshots/`*

---

## D. Processor Flags

| Flag | Name | Description |
|------|------|-------------|
| ZF | Zero Flag | Set when result is zero |
| CF | Carry Flag | Unsigned carry/borrow |
| SF | Sign Flag | MSB of result |
| OF | Overflow Flag | Signed overflow |

### Flag Results

| Operation | Result | ZF | CF | SF | OF |
|-----------|--------|----|----|----|----|
| `25 - 25` | 0 | 1 | 0 | 0 | 0 |
| `3 - 5` (16-bit) | 0xFFFE | 0 | 1 | 1 | 0 |
| `127 + 1` (8-bit) | 0x80 | 0 | 0 | 1 | 1 |

**Explanation:**
- `25 - 25 = 0` → ZF=1
- `3 - 5`: unsigned borrow → CF=1; result 0xFFFE has MSB=1 → SF=1; signed -2 fits → OF=0
- `127 + 1`: max positive signed 8-bit + 1 wraps to -128 → OF=1; unsigned 128 fits → CF=0; MSB=1 → SF=1

**Signed overflow vs unsigned carry:** CF tracks unsigned out-of-range; OF tracks signed sign errors.


## E. Bitwise Operations

Operands: `bit_a = 0x3C` (`0011 1100`), `bit_b = 0x0F` (`0000 1111`).

| Operation | A | B | Result | Binary |
|-----------|---|---|--------|--------|
| AND | 0x3C | 0x0F | 0x0C | 0000 1100 |
| OR | 0x3C | 0x0F | 0x3F | 0011 1111 |
| XOR | 0x3C | 0x0F | 0x33 | 0011 0011 |
| NOT | 0x3C | — | 0xC3 | 1100 0011 |

- **AND:** 1 only where both bits are 1
- **OR:** 1 where at least one bit is 1
- **XOR:** 1 where bits differ
- **NOT:** Inverts all bits; does not modify flags

All results stored in memory (`result_and`, `result_or`, `result_xor`, `result_not`).


## F. Instructions to Compile and Run

**Requirements:** SASM with NASM configured for x86-64.

1. Open SASM → Settings → Build → select NASM, x86-64 mode
2. Open `src/register_analyzer.asm`
3. Press F9 to build and run
4. Set breakpoints after key instructions; use Debug mode to inspect Registers, RFLAGS, and Memory

**Source file:** `src/register_analyzer.asm`

---

## G. Reflection

This assignment clarified how x86-64 sub-registers map onto 64-bit registers, especially why 32-bit writes zero-extend while 8/16-bit writes preserve upper bits. Addressing modes showed how array indexing translates to `Base + Index×Scale + Displacement` with scale 8 for 64-bit elements. Flag experiments required breakpoints immediately after arithmetic instructions since later operations overwrite RFLAGS. The CF vs OF distinction became concrete through `3 - 5` and `127 + 1`. Bitwise operations reinforced how AND/OR/XOR/NOT manipulate individual bits, with NOT leaving flags unchanged. Main challenge: placing breakpoints correctly to inspect flags before modification.

*Screenshots: 
![s1](docs/screenshots/s1.png)
![s2](docs/screenshots/s2.png)
![s3](docs/screenshots/s3.png)
![s4](docs/screenshots/s4.png)
![s5](docs/screenshots/s5.png)
![s6](docs/screenshots/s6.png)
![s7](docs/screenshots/s7.png)
![s8](docs/screenshots/s8.png)
![s9](docs/screenshots/s9.png)
