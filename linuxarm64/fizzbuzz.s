.section .rodata
fizz:
    .ascii "fizz"
.equ fizz_len, . - fizz
buzz:
    .ascii "buzz"
.equ buzz_len, . - buzz
fizzbuzz:
    .ascii "fizzbuzz"
.equ fizzbuzz_len, . - fizzbuzz
separator:
    .ascii ", "
.equ separator_len, . - separator
period:
    .ascii "."

.section .bss
number_buffer:
    .skip 3

.section .text
.global _start
_start:
    mov x19, #1

.loop:
    mov x10, #15
    udiv x9, x19, x10
    msub x11, x9, x10, x19
    cbz x11, .print_fizzbuzz

    mov x10, #3
    udiv x9, x19, x10
    msub x11, x9, x10, x19
    cbz x11, .print_fizz

    mov x10, #5
    udiv x9, x19, x10
    msub x11, x9, x10, x19
    cbz x11, .print_buzz

    bl .print_number
    b .item_done

.print_fizzbuzz:
    adrp x1, fizzbuzz
    add x1, x1, :lo12:fizzbuzz
    mov x2, #fizzbuzz_len
    bl .write_stdout
    b .item_done

.print_fizz:
    adrp x1, fizz
    add x1, x1, :lo12:fizz
    mov x2, #fizz_len
    bl .write_stdout
    b .item_done

.print_buzz:
    adrp x1, buzz
    add x1, x1, :lo12:buzz
    mov x2, #buzz_len
    bl .write_stdout

.item_done:
    cmp x19, #100
    b.eq .next_number
    adrp x1, separator
    add x1, x1, :lo12:separator
    mov x2, #separator_len
    bl .write_stdout

.next_number:
    add x19, x19, #1
    cmp x19, #101
    b.lo .loop

    adrp x1, period
    add x1, x1, :lo12:period
    mov x2, #1
    bl .write_stdout

    mov x0, #0
    mov x8, #93
    svc #0

.write_stdout:
    mov x0, #1
    mov x8, #64
    svc #0
    ret

.print_number:
    adrp x1, number_buffer
    add x1, x1, :lo12:number_buffer
    add x1, x1, #3
    mov x9, x19
    mov x10, #10
    mov x12, #0

.convert:
    udiv x11, x9, x10
    msub x13, x11, x10, x9
    sub x1, x1, #1
    add x13, x13, #'0'
    strb w13, [x1]
    add x12, x12, #1
    mov x9, x11
    cbnz x9, .convert

    mov x2, x12
    b .write_stdout
