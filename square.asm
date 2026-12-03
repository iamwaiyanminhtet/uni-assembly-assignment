section .data
    square_msg db "Enter size to generate square (2-10) | type 0 or Enter to go back to main menu: ", 0

section .text
    global draw_square
    global generate_square

    extern print_string
    extern print_newline
    extern print_char
    extern get_valid_input
    extern get_user_symbol

    extern get_user_color
    extern apply_color
    extern reset_color_terminal

;---------------------------------------------------------
; draw_square
;---------------------------------------------------------
draw_square:
.menu:
    mov rdi, square_msg
    mov rsi, 2
    mov rdx, 10
    call get_valid_input

    cmp rax, 0
    je .exit

    mov r12, rax                 ; size

    call get_user_symbol
    mov r13, rax                 ; symbol

    call get_user_color
    mov r14, rax                 ; color

    mov rdi, r14
    call apply_color

    mov rdi, r12                 ; size
    mov rsi, r13                 ; symbol
    call generate_square

    call reset_color_terminal

    jmp .menu

.exit:
    ret


;---------------------------------------------------------
; generate_square
;
; Input:
;   rdi = size
;   rsi = symbol
;---------------------------------------------------------
generate_square:
    push r12
    push r13
    push r14
    push r15

    mov r12, rdi                 ; size
    mov r13, rsi                 ; symbol

    xor r14, r14                 ; row = 0

.row_loop:
    cmp r14, r12
    jge .done

    xor r15, r15                 ; col = 0

.col_loop:
    cmp r15, r12
    jge .next_row

    mov dil, r13b
    call print_char

    mov dil, ' '
    call print_char

    inc r15
    jmp .col_loop

.next_row:
    call print_newline
    inc r14
    jmp .row_loop

.done:
    call print_newline

    pop r15
    pop r14
    pop r13
    pop r12
    ret