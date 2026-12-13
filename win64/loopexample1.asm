includelib kernel32.lib                 ; Windows kernel interface.
GetStdHandle proto                      ; Retrieve console I/O handles.
WriteConsoleA proto                      ; Write text to the console.
ReadConsoleA proto                       ; Read text from the console.
Console equ -11                          ; Standard output device code.
Keyboard equ -10                         ; Standard input device code.
MaxBuf equ 20                            ; Maximum input buffer size.
ExitProcess proto

.code

; Read lines from the console and echo each line back.
; Continue until the user presses Enter on an empty line.

main proc

    sub RSP, 40                          ; Reserve shadow space and maintain alignment.

    ; Get the handles for console input and output.

    mov RCX, Console                     ; Standard output device.
    call GetStdHandle                    ; Handle is returned in RAX.
    mov stdout, RAX                      ; Save the console output handle.

    mov RCX, Keyboard                    ; Standard input device.
    call GetStdHandle                    ; Handle is returned in RAX.
    mov stdin, RAX                       ; Save the console input handle.

    ; Display the prompt.
nxtlin:
    mov RCX, stdout                      ; Console output handle.
    lea RDX, msg                         ; Prompt string.
    mov R8, lengthof msg                 ; Number of characters to display.
    lea R9, nbwr                         ; Receives the number of bytes written.
    call WriteConsoleA

    ; Read a line from the keyboard.
    mov RCX, stdin                       ; Console input handle.
    mov R8, MaxBuf                       ; Maximum number of characters to read.
    lea RDX, keymsg                      ; Input buffer.
    lea R9, nbrd                         ; Receives the number of bytes read.
    call ReadConsoleA

    ; Echo the input one character at a time.
    lea R12, keymsg                      ; Pointer to the first input character.
    mov R13, nbrd                        ; Number of characters read.

inloop:
    mov RCX, stdout                      ; Console output handle.
    mov RDX, R12                         ; Current character to display.
    mov R8, 1                            ; Write one character.
    lea R9, nbwr                         ; Receives the number of bytes written.
    call WriteConsoleA

    mov RCX, stdout                      ; Console output handle.
    lea RDX, newln                       ; Carriage return and line feed.
    mov R8, 2                            ; Length of the newline buffer.
    lea R9, nbwr                         ; Receives the number of bytes written.
    call WriteConsoleA

    inc R12                              ; Advance to the next character.
    dec R13                              ; Decrement the remaining character count.
    jg inloop                            ; Continue until all input is echoed.

    ; Stop if the input contained only Enter (CR/LF).
    mov R8, nbrd                         ; Number of bytes read.
    cmp R8, 2                            ; CR and LF together occupy two bytes.
    jg nxtlin                            ; Prompt again if the line was not empty.

    add RSP, 40                         ; Restore the stack pointer.
    mov RCX, 0                          ; Exit status code.
    call ExitProcess                    ; Return control to Windows.

main endp

.data
msg    byte "Please enter text message: "
keymsg byte MaxBuf DUP (?)               ; Keyboard input buffer.
newln  byte 0DH, 0AH                     ; Carriage return and line feed.
stdout qword ?                           ; Console output handle.
nbwr   qword ?                           ; Number of bytes written.
stdin  qword ?                           ; Console input handle.
nbrd   qword ?                           ; Number of bytes read.

end