section .data
    msg db 'Hello, World! (64-bit)', 10  ; The string with a newline character
    msg_len equ $ - msg                  ; Dynamically calculates the string length

section .text
    global _start

_start:
    ; 1. sys_write (Print text to screen)
    mov rax, 1          ; 64-bit Linux syscall number for sys_write
    mov rdi, 1          ; File descriptor 1 = stdout (terminal)
    mov rsi, msg        ; Pointer to our message string
    mov rdx, msg_len    ; Length of our message
    syscall             ; Trigger modern hardware system call

    ; 2. sys_exit (Cleanly close the program)
    mov rax, 60         ; 64-bit Linux syscall number for sys_exit
    mov rdi, 0          ; Return status code 0 (Success)
    syscall             ; Trigger modern hardware system call