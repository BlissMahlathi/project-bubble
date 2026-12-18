
; =====================================================
; PROJECT BUBBLE
; M0 - Assembly Foundation
; Architecture: x86-64
; Platform: Linux
; Assembler: NASM
; =====================================================

default rel

global _start

section .rodata

    message db "PROJECT BUBBLE CORE INITIALIZED", 10
    message_len equ $ - message

section .text

_start:

    ; -----------------------------------------------
    ; Linux syscall: write()
    ;
    ; RAX = syscall number
    ; RDI = file descriptor
    ; RSI = buffer address
    ; RDX = buffer length
    ; -----------------------------------------------

    mov eax, 1
    mov edi, 1

    lea rsi, [rel message]

    mov edx, message_len

    syscall

    ; Verify that the entire message was written.

    cmp rax, message_len
    jne .failure

    ; -----------------------------------------------
    ; Linux syscall: exit(0)
    ; -----------------------------------------------

    mov eax, 60
    xor edi, edi

    syscall


.failure:

    ; Exit with failure status.

    mov eax, 60
    mov edi, 1

    syscall


section .note.GNU-stack noalloc noexec nowrite progbits
