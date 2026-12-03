section .data
    trapezoid_msg     db "Enter height to generate trapezoid (3-10) | type 0 Enter to go back to main menu: ", 0
    top_width_msg     db "Enter top width (4-10): ", 0
    invalid_size_msg  db "Invalid size! Must be between 3 and 10.", 10, 0

section .text
    global draw_trapezoid
    extern print_char
    extern print_string
    extern print_newline
    extern get_valid_input
    extern get_user_symbol
    extern exit_program
    extern get_user_color
    extern apply_color
    extern reset_color_terminal

draw_trapezoid:
    mov rdi, trapezoid_msg
    mov rsi, 3              ; min value
    mov rdx, 10               ; max value
    call get_valid_input
    cmp rax, 0
    je done                   ; return to main, if invalid value
    mov r12, rax               ; save height to r12

    mov rdi, top_width_msg
    mov rsi, 4                ; min top width
    mov rdx, 10                ; max top width
    call get_valid_input
    cmp rax, 0
    je done
    mov r13, rax               ; save top width to r13

    ; ask symbol to generate // if it is word, the first character will be used
    call get_user_symbol
    mov r14, rax                ; save symbol in r14

    ; ask for color
    call get_user_color
    mov r15, rax                ; save selected color (1-8)

    ; apply selected color
    mov rdi, r15
    call apply_color

    ; draw trapezoid
    mov rdi, r12                ; height
    mov rsi, r13                ; top width
    mov rdx, r14                ; symbol
    call print_trapezoid

    ; restore terminal color
    call reset_color_terminal

    jmp draw_trapezoid

; print_trapezoid :
;
; inputs: rdi = height, rsi = top_width, rdx = symbol

print_trapezoid:
    cmp rdi, 0
    jle done
    push rbx
    push r12
    push r13
    push r14
    push r15
    mov r12, rdi              ; r12 = total rows/height
    mov rbx, rsi               ; rbx = top width
    mov r15, rdx               ; r15 = symbol
    mov r13, 1                 ; r13 = current row (i = 1)
.row_loop:
    ; calculate and print spaces
    mov r14, r12
    sub r14, r13
    cmp r14, 0
    jle .prep_symbols
    shl r14, 1                ; r14 = (height - i) * 2
.space_loop:
    mov dil, ' '               ; Print space
    call print_char
    dec r14
    jnz .space_loop
.prep_symbols:
    ; calculate and print symbols
    mov r14, r13
    dec r14
    shl r14, 1
    add r14, rbx               ; symbol count = top_width + (2 * (i - 1))
.symbol_loop:
    ; print symbol
    mov dil, r15b               ; Use the symbol passed in r15
    call print_char
    ; print space
    mov dil, ' '
    call print_char
    dec r14
    jnz .symbol_loop
    ; newline and loop again
    call print_newline
    inc r13
    cmp r13, r12
    jle .row_loop
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
done:
    ret