section .data
    msg db "Hello", 10

section .text
    global _start

_start:
    mov rax, 10
    mov rbx, 10

    cmp rax, rbx        ; Performs (rax - rbx) under the hood. 
                        ; Since 10 - 10 = 0, the Zero Flag (ZF) is set to 1.
    je _equal_path      ; "Jump if Equal": Checks ZF. Because ZF is 1, it jumps!

_not_equal_path:
    ; This block runs ONLY if RAX and RBX are not equal
    mov rdi, 99         ; Exit code 99 (failure)
    jmp _exit

_equal_path:
    ; This block runs because RAX and RBX are equal
    mov rax, 1
    mov rdi, 1
    mov rsi, msg
    mov rdx, 6
    syscall  
    
    jmp _exit     ; Exit code 0 (success)

_exit:
    mov rax, 60         ; sys_exit
    syscall