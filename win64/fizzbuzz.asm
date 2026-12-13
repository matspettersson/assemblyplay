extrn GetStdHandle:proc
extrn WriteFile:proc
extrn ExitProcess:proc

STD_OUTPUT_HANDLE equ -11       ; Standard output device code.

; C:\Users\matsp\Documents\development\GitHub\assemblyplay\win64
; "C:\Program Files (x86)\Windows Kits\10\Debuggers\x64\cdb.exe" fizzbuzz.exe
; To step through the assembly one instruction at a time in CDB:
; Set a breakpoint at main and run to it:
; bu fizzbuzz!main
; g
; At the breakpoint, view the instructions at the current location:
; u @rip
; Use t to execute one instruction, including stepping into a call. Use p to step over a call:
; t

; The div instruction is an unsigned division operation. 
; If the operand is an 8-bit operand, div divides the AX register by the operand, 
; leaving the quotient in AL and the remainder (modulo) in AH. 
; If the operand is a 16-bit quantity, the div instruction divides the 32-bit 
; quantity in DX:AX by the operand, leaving the quotient in AX and the remainder 
; in DX. With 32-bit operands, div divides the 64-bit value in EDX:EAX by the 
; operand, leaving the quotient in EAX and the remainder in EDX. Finally, 
; with 64-bit operands, div divides the 128-bit value in RDX:RAX by the operand, 
; leaving the quotient in RAX and the remainder in RDX.
;
;
; In x64 assembly, div puts the quotient in RAX and the remainder in RDX. 
; For integer division, 9 / 10 gives quotient 0, remainder 9
; mov     rax, 9
;xor     edx, edx        ; clear the high half of the dividend
;mov     rcx, 10
;div     rcx             ; RDX:RAX / RCX
; Afterward, RAX = 0 and RDX = 9. 


.data
fizzbuzz db "fizzbuzz"
fizz     db "fizz"
buzz     db "buzz"
comma    db ", "
period   db "."
stdout   qword ?
written  dd 0
number   dq 1

.code
main proc
    sub     rsp, 40

    mov     ecx, STD_OUTPUT_HANDLE
    call    GetStdHandle
    mov     stdout, rax

    mov     number, 1
numberloop:
    mov     rax, number
    xor     edx, edx
    mov     ecx, 15
    div     rcx
    test    rdx, rdx
    jz      emitfizzbuzz

    mov     rax, number
    xor     edx, edx
    mov     ecx, 3
    div     rcx
    test    rdx, rdx
    jz      emitfizz

    mov     rax, number
    xor     edx, edx
    mov     ecx, 5
    div     rcx
    test    rdx, rdx
    jz      emitbuzz

    mov     rcx, number
    call    printnumber
    jmp     itememitted

emitfizzbuzz:
    lea     rcx, fizzbuzz
    mov     edx, lengthof fizzbuzz
    call    writebuffer
    jmp     itememitted

emitfizz:
    lea     rcx, fizz
    mov     edx, lengthof fizz
    call    writebuffer
    jmp     itememitted

emitbuzz:
    lea     rcx, buzz
    mov     edx, lengthof buzz
    call    writebuffer

itememitted:
    cmp     number, 100
    je      nextnumber
    lea     rcx, comma
    mov     edx, lengthof comma
    call    writebuffer

nextnumber:
    inc     number
    cmp     number, 101
    jb      numberloop

    lea     rcx, period
    mov     edx, lengthof period
    call    writebuffer

    xor     ecx, ecx
    call    ExitProcess
main endp

printnumber proc
    sub     rsp, 56

    mov     rax, rcx
    lea     r10, [rsp+43]
    xor     r11d, r11d

convertloop:
    xor     edx, edx
    mov     r8d, 10
    div     r8
    dec     r10
    add     dl, '0'
    mov     byte ptr [r10], dl
    inc     r11d
    test    rax, rax
    jnz     convertloop

    mov     rcx, r10
    mov     rdx, r11
    call    writebuffer

    add     rsp, 56
    ret
printnumber endp

; Takes a buffer pointer in RCX and its byte length in RDX.
writebuffer proc
    sub     rsp, 56
    mov     qword ptr [rsp+32], 0
    mov     qword ptr [rsp+40], rcx
    mov     qword ptr [rsp+48], rdx

    mov     rcx, stdout
    mov     rdx, qword ptr [rsp+40]
    mov     r8d, dword ptr [rsp+48]
    lea     r9, written
    call    WriteFile

    add     rsp, 56
    ret
writebuffer endp

end