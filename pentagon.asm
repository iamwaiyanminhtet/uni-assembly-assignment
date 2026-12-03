section .data
    pentagon_msg db "Enter size to generate pentagon (2-10) | type 0 or Enter to go back to main menu: ", 0
    invalid_size_msg db "Invalid size! Must be between 2 and 10.", 10, 0

section .text
    global draw_pentagon

    extern print_char
    extern print_string
    extern print_newline
    extern get_valid_input
    extern generate_square
    extern get_user_symbol
    extern exit_program

    extern get_user_color
    extern apply_color
    extern reset_color_terminal

draw_pentagon:
    mov rdi, pentagon_msg
    mov rsi, 2               ; min value
    mov rdx, 10              ; max value
    call get_valid_input

    cmp rax, 0
    je done                  ; return to main menu

    mov r12, rax             ; save size

    ; ask for symbol
    call get_user_symbol
    mov r13, rax             ; save symbol

    ; ask for color
    call get_user_color
    mov r14, rax             ; save selected color (1-8)

    ; apply selected color
    mov rdi, r14
    call apply_color

    ; draw roof
    mov rdi, r12             ; height
    mov rsi, r13             ; symbol
    call print_pyramid

    ; draw square base
    mov r8, r12
    shl r8, 1                ; r8 = (2 * size)
    dec r8                   ; r8 = (2 * size) - 1

    mov rdi, r8              ; base size
    mov rsi, r13             ; symbol
    call generate_square

    ; restore terminal color
    call reset_color_terminal

    jmp draw_pentagon

;-------------------------------------------------------------
;-------------------------------------------------------------
; print_pyramid : 
;
; inputs: rdi = height, rsi = symbol
;-------------------------------------------------------------
print_pyramid:
    cmp rdi, 0
    jle done

    push r12
    push r13
    push r14
    push r15

    mov r12, rdi             ; r12 = total rows/height
    mov r15, rsi             ; r15 = symbol
    mov r13, 1               ; r13 = current row (i = 1)

.row_loop:
    ; calculate and print spaces
    mov r14, r12
    sub r14, r13

    cmp r14, 0
    jle .prep_stars     

    shl r14, 1               ; r14 = (N - i) * 2

.space_loop:
    mov dil, ' '             ; Print space
    call print_char
    dec r14
    jnz .space_loop

.prep_stars:
    ; calculate and print symbols
    mov r14, r13
    shl r14, 1          
    dec r14                  ; symbol count = (2 * i) - 1

.star_loop:
    ; print symbol
    mov dil, r15b            ; Use the symbol passed in r15
    call print_char

    ; print space
    mov dil, ' '
    call print_char

    dec r14
    jnz .star_loop

    ; newline and loop again
    call print_newline

    inc r13             
    cmp r13, r12        
    jle .row_loop

    pop r15
    pop r14
    pop r13
    pop r12


done:
    ret

