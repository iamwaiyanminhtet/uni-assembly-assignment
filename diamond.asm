section .data
    diamond_msg      db "Enter size to generate diamond (2-10) | type 0 or Enter to go back: ", 0


section .text
    global draw_diamond

    ; import utility funcs
    extern print_string
    extern print_newline
    extern print_char

    extern get_valid_input
    extern get_user_symbol
    extern get_user_color
    extern apply_color
    extern reset_color_terminal

draw_diamond:
    ; 1. Ask for size (min = 3, max = 10)
    mov rdi, diamond_msg
    mov rsi, 3               ; min value
    mov rdx, 10              ; max value
    call get_valid_input

    cmp rax, 0
    je diamond_exit          ; Exit if user typed 0

    push rax                 ; Save N (diamond size)

    ; 2. Ask for symbol
    call get_user_symbol
    mov r13, rax             ; R13 = Custom Symbol

     ; ask for color
    call get_user_color
    mov r14, rax             ; save selected color (1-8)

    ; apply selected color
    mov rdi, r14
    call apply_color

    pop rax                  ; Restore N (size)
    mov r12, rax             ; R12 = N (Total Size)

    ; Set Selected Terminal Color
    call apply_color

    ; =========================================================
    ; TOP HALF (Row Y = 0 to N-1)
    ; =========================================================
    xor r14, r14             ; R14 = Y (Row counter = 0)

top_loop:
    cmp r14, r12
    jge start_bottom

    ; --- Print Spaces (N - 1 - Y) ---
    mov r15, r12
    sub r15, 1
    sub r15, r14
    call print_spaces_loop

    ; --- Print Custom Symbol (2 * Y + 1) ---
    lea r15, [r14 + r14 + 1]
    call print_symbols_loop

    call print_newline
    inc r14
    jmp top_loop

    ; =========================================================
    ; BOTTOM HALF (Row Y = N-2 down to 0)
    ; =========================================================
start_bottom:
    lea r14, [r12 - 2]       ; Y = N - 2

bottom_loop:
    cmp r14, 0
    jl reset_and_exit

    ; --- Print Spaces (N - 1 - Y) ---
    mov r15, r12
    sub r15, 1
    sub r15, r14
    call print_spaces_loop

    ; --- Print Custom Symbol (2 * Y + 1) ---
    lea r15, [r14 + r14 + 1]
    call print_symbols_loop

    call print_newline
    dec r14
    jmp bottom_loop

reset_and_exit:
    ; Reset terminal color back to default
    call reset_color_terminal
    jmp draw_diamond

diamond_exit:
    ret

; =========================================================
; HELPER FUNCTIONS
; =========================================================

print_spaces_loop:
    cmp r15, 0
    jle .done
    mov rdi, ' '
    call print_char
    dec r15
    jmp print_spaces_loop
.done:
    ret

print_symbols_loop:
    cmp r15, 0
    jle .done
    mov rdi, r13
    call print_char
    dec r15
    jmp print_symbols_loop
.done:
    ret
