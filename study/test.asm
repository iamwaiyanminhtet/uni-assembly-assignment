section .data
    text db "Name? : "
    text1 db "Hello, "

section .bss
    name resb 16

section .text
    global_start

_start:
    call _print_asks_hello
    call _ask_hello
    call _print_hello
    call _print_name

    mov rax, 60
    mov rdi, 0
    syscall

_print_asks_hello:
    mov rax, 1
    mov rdi, 1
    mov rsi, text
    mov rdx, 8
    syscall
    ret

_ask_hello:
    mov rax, 0
    mov rdi, 0
    mov rsi, name
    mov rdx, 16
    syscall
    ret

_print_hello:
    mov rax, 1
    mov rdi, 1
    mov rsi, text1
    mov rdx, 7
    syscall
    ret

_print_name:
    mov rax, 1
    mov rdi, 1
    mov rsi, name
    mov rdx, 16
    syscall
    ret