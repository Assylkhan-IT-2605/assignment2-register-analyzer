
; Assignment 2: Registers, Addressing Modes, Processor Flags,
;               and Bitwise Operations (x86-64 NASM / SASM)

section .data
    ; Part 1: Register Operations
    value_a     dq  100
    value_b     dq  250
    value_c     dq  500
    byte_data   db  0x3A
    word_data   dw  0x1234

    ;Part 2: Addressing Mode
    numbers     dq  10, 20, 30, 40, 50

    ; Storage for retrieved values
    first_elem  dq  0
    indirect_val dq 0
    based_idx   dq  0
    elem_1      dq  0          ; numbers[1]
    elem_2      dq  0          ; numbers[2]
    elem_4      dq  0          ; numbers[4]

    ; Part 4: Bitwise Operations
    bit_a       db  0x3C
    bit_b       db  0x0F

    result_and  db  0
    result_or   db  0
    result_xor  db  0
    result_not  db  0

section .bss
section .text
global main
main:
    xor rbp, rbp
    
    ;1) REGISTER OPERATIONS AND ORGANIZATION
    ; Task 1: Register Assignment
    mov     rax, [value_a]
    mov     rbx, [value_b]
    mov     rcx, [value_c]
    mov     al,  [byte_data]
    mov     dx,  [word_data]

    ;Task 2: Register Relationships experiment
    mov     rax, 0x123456789ABCDEF0
    nop

    mov     al, 0x55
    nop 

    mov     ax, 0x1122
    nop

    mov     eax, 0xAABBCCDD
    nop

    ; 2)ADDRESSING MODES
    ;Part A: Register and Immediate Addressing
    mov     rax, rbx            ; register addressing
    mov     rcx, 100            ; immediate addressing
    mov     rdx, 0x1234

    ;Part B: Memory Addressing
    ; Task 1: Direct Memory Addressing
    mov     rax, [numbers]      ; first elem (10)

    ; Task 2: Register Indirect Addressing
    lea     rbx, [numbers]
    mov     rax, [rbx]
    mov     [indirect_val], rax

    ; Task 3: Based-Indexed Addressing
    lea     rbx, [numbers]
    mov     rcx, 2
    mov     rax, [rbx + rcx*8]  ;30
    mov     [based_idx], rax

    ; Task 4: Displacement + Indexed Addressing
    ; numbers[1] = 20
    lea     rbx, [numbers]
    mov     rcx, 1
    mov     rax, [rbx + rcx*8]
    mov     [elem_1], rax

    ; numbers[2] = 30
    mov     rcx, 2
    mov     rax, [rbx + rcx*8]
    mov     [elem_2], rax

    ; numbers[4] = 50
    mov     rcx, 4
    mov     rax, [rbx + rcx*8]
    mov     [elem_4], rax

    ;3) PROCESSOR FLAGS
    ;Part A: Zero Flag (ZF)
    mov     rax, 25
    sub     rax, 25
    nop

    ;Part B + C: Carry Flag (CF) and Sign Flag (SF)
    mov     ax, 3
    sub     ax, 5 
    nop

    ; --- Part D: Overflow Flag (OF) ---
    mov     al, 127
    add     al, 1  
    nop 

    ; 4) BITWISE OPERATIONS
    ; AND
    mov     al, [bit_a]         ; 0x3C = 0011 1100
    and     al, [bit_b]         ; 0x0F = 0000 1111
                                ; result   0000 1100 = 0x0C
    mov     [result_and], al

    ; OR
    mov     al, [bit_a]
    or      al, [bit_b]
    mov     [result_or], al

    ; XOR
    mov     al, [bit_a]
    xor     al, [bit_b]
    mov     [result_xor], al

    ;NOT
    mov     al, [bit_a]
    not     al
    mov     [result_not], al


    xor     rax, rax
    ret