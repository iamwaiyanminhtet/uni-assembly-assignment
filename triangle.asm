section .data
    triangle_msg db "Enter size to generate triangle (3-10) | type 0 or Enter to go back to main menu: ", 0

section .text
    global draw_triangle

    extern print_char
    extern print_string
    extern print_newline
    extern get_valid_input
    extern get_user_symbol

    extern get_user_color
    extern apply_color
    extern reset_color_terminal

draw_triangle:
    ; ask size
    mov rdi, triangle_msg
    mov rsi, 3                  
    mov rdx, 10               
    call get_valid_input

    cmp rax, 0
    je done                   

    mov r12, rax              

    ; ask symbol
    call get_user_symbol
    mov r13, rax    

    xor rax,rax          

    ; ask color
    call get_user_color
    mov r14, rax              

    ; apply selected color
    mov rdi, r14
    call apply_color

    ; draw triangle
    mov rdi, r12                ; size
    mov rsi, r13                ; symbol
    call print_triangle

    ; restore terminal color
    call reset_color_terminal

    jmp draw_triangle

done:
    ret

;---------------------------------------------------------
; print_triangle
;
; inputs:
;   rdi = size
;   rsi = symbol
;---------------------------------------------------------
print_triangle:
    cmp rdi, 0
    jle .exit

    push r12
    push r13
    push r14

    mov r12, rdi                ; current row length
    mov r13, rsi                ; symbol

.row_loop:
    mov r14, r12                ; print character

.char_loop:
    mov dil, r13b
    call print_char

    ; print space
    mov dil, ' '
    call print_char

    dec r14
    jnz .char_loop

    call print_newline

    dec r12
    jnz .row_loop

    pop r14
    pop r13
    pop r12

.exit:
    ret