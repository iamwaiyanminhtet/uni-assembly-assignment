section .data 
    newline db 10


section .bss
    digit_space resb 100
    digit_space_pos resq 1

    input_buffer resb 32
    char_buffer resb 1

section .text
    global _start

_start:
    ; --- TEST 1: Print 123 ---
    mov rax, 123        ; Put the integer we want to print into RAX
    call _print_int     ; Call our subroutine

    ; --- TEST 2: Print 1337 ---
    mov rax, 1337       ; Put a different integer into RAX
    call _print_int     ; Call the exact same subroutine again

    ; --- EXIT PROGRAM ---
    mov rax, 60         ; sys_exit
    mov rdi, 0          ; exit code 0
    syscall

print_char:
    mov [char_buffer], al

    mov rax,1         
    mov rdi,1         
    mov rsi,char_buffer
    mov rdx,1
    syscall
    ret
    
; -------------------------------------


; -------------------------------------
; to print string 
;   mov rsi,msg
;   call print_string

print_string:
    push rsi
    mov rbx,0

count:
    cmp byte [rsi],0
    je print

    inc rsi
    inc rbx
    jmp count

print:
    mov rax,1
    mov rdi,1
    pop rsi
    mov rdx,rbx

    syscall
    ret
; -------------------------------------


; -------------------------------------
; call
; call print_newline
; to print a new line

print_newline:
    mov rax,1
    mov rdi,1
    mov rsi,newline
    mov rdx,1

    syscall
    ret
; -------------------------------------


_print_int:

    mov rcx, digit_space
    mov [digit_space_pos], rcx


; Extract digits

_math_loop:
    xor rdx, rdx
    mov rbx, 10

    div rbx


    add rdx, '0'


    mov rcx, [digit_space_pos]
    mov [rcx], dl

    inc rcx
    mov [digit_space_pos], rcx


    cmp rax,0
    jne _math_loop



; Print digits backward

_print_loop:

    mov rcx,[digit_space_pos]

    dec rcx

    mov [digit_space_pos],rcx


    mov al,[rcx]

    call print_char


    mov rcx,[digit_space_pos]

    cmp rcx,digit_space

    jg _print_loop


    call print_newline

    ret