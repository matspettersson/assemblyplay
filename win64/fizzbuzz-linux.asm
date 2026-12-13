global _start

section .data
fizz        db "fizz"
fizz_len    equ $ - fizz
buzz        db "buzz"
buzz_len    equ $ - buzz
fizzbuzz    db "fizzbuzz"
fizzbuzz_len equ $ - fizzbuzz
separator   db ", "
separator_len equ $ - separator
period      db "."

section .bss
number_buffer resb 3

section .text
_start:
    mov     r12d, 1

.loop:
    mov     eax, r12d
    xor     edx, edx
    mov     ecx, 15
    div     ecx
    test    edx, edx
    jz      .print_fizzbuzz

    mov     eax, r12d
    xor     edx, edx
    mov     ecx, 3
    div     ecx
    test    edx, edx
    jz      .print_fizz

    mov     eax, r12d
    xor     edx, edx
    mov     ecx, 5
    div     ecx
    test    edx, edx
    jz      .print_buzz

    call    print_number
    jmp     .item_done

.print_fizzbuzz:
    lea     rsi, [rel fizzbuzz]
    mov     edx, fizzbuzz_len
    call    write_stdout
    jmp     .item_done

.print_fizz:
    lea     rsi, [rel fizz]
    mov     edx, fizz_len
    call    write_stdout
    jmp     .item_done

.print_buzz:
    lea     rsi, [rel buzz]
    mov     edx, buzz_len
    call    write_stdout

.item_done:
    cmp     r12d, 100
    je      .next_number
    lea     rsi, [rel separator]
    mov     edx, separator_len
    call    write_stdout

.next_number:
    inc     r12d
    cmp     r12d, 101
    jb      .loop

    lea     rsi, [rel period]
    mov     edx, 1
    call    write_stdout

    mov     eax, 60             ; exit
    xor     edi, edi
    syscall

; Input: RSI = buffer address, RDX = byte count
write_stdout:
    mov     eax, 1              ; write
    mov     edi, 1              ; stdout
    syscall
    ret

; Prints the number held in R12D.
print_number:
    lea     rsi, [rel number_buffer + 3]
    mov     eax, r12d
    mov     r8d, 10
    xor     r9d, r9d

.convert:
    xor     edx, edx
    div     r8d                 ; EAX = quotient, EDX = remainder
    dec     rsi
    add     dl, '0'
    mov     [rsi], dl
    inc     r9d
    test    eax, eax
    jnz     .convert

    mov     edx, r9d
    call    write_stdout
    ret