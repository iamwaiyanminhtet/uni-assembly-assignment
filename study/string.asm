section .data
    msg db "Hello World", 10, 0

section .text
    global _start

_start:
    mov rax, msg
    call _print_string

    mov rax, 60
    mov rdi, 0
    syscall


_print_string :
    push rax
    mov rbx, 0

_count_loop :
    inc rax
    inc rbx
    mov cl, [rax]
    cmp cl, 0
    jne _count_loop

    mov rax, 1
    mov rdi, 1
    pop rsi
    mov rdx, rbx
    syscall
    ret