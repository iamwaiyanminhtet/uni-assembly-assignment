section .data
    msg db 0,10

section .text
    global _start:

_start:
    ; addition, subtraction
    mov rax, 3
    add rax, 5 ; rax becomes 8
    sub rax, 2 ; rax becomes 6

    ; multiplication
    mov rbx, 1
    mul rbx ; rax is still 6

    ; division
    mov rbx, 2
    xor rdx, rdx
    div rbx ;rax becomes 3
    
    call _print_num

    mov rax, 60
    mov rdi, 0
    syscall


_print_num:
    add rax, 48
    mov [msg], al 

    mov rax, 1
    mov rdi, 1
    mov rsi, msg
    mov rdx, 2
    syscall
    ret