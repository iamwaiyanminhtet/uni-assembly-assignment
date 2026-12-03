section .data
    msg db 'Hello, World! (32-bit)', 10  ; The string with a newline character
    msg_len equ $ - msg                  ; Dynamically calculates the string length

section .text
    global _start

_start:
    ; 1. sys_write (Print text to screen)
    mov eax, 4          ; 32-bit Linux syscall number for sys_write
    mov ebx, 1          ; File descriptor 1 = stdout (terminal)
    mov ecx, msg        ; Pointer to our message string
    mov edx, msg_len    ; Length of our message
    int 0x80            ; Trigger software interrupt to call the Linux kernel

    ; 2. sys_exit (Cleanly close the program)
    mov eax, 1          ; 32-bit Linux syscall number for sys_exit
    mov ebx, 0          ; Return status code 0 (Success)
    int 0x80            ; Trigger software interrupt