section .data
    invalid_error_msg db "Please choose valid option!", 0

section .text
    global _start

    ; utils

    extern print_menu
    extern print_string
    extern print_newline

    extern read_int

    extern valid_range
    extern exit_program

    ; utils 

    extern draw_triangle
    extern draw_square
    extern draw_diamond
    extern draw_trapezoid
    extern draw_pentagon


_start:
    call print_menu
    call read_int      

    ; set min and max
    mov rsi, 1             
    mov rdi, 6             

    ; store read_int value
    push rax              

    ; check if it is in range or not, 1 or 0
    call valid_range       
    cmp rax, 0
    je handle_invalid_range


    ; restore original read_int value
    pop rax                

    cmp rax, 6
    je exit_program   

    cmp rax, 1
    je run_triangle  

    cmp rax, 2
    je run_square    

    cmp rax, 3
    je run_diamond 

    cmp rax, 4
    je run_trapezoid

    cmp rax, 5
    je run_pentagon

    jmp exit_program   


run_triangle:
    call draw_triangle
    jmp _start    

run_square:
    call draw_square 
    jmp _start

run_diamond:
    call draw_diamond 
    jmp _start

run_trapezoid:
    call draw_trapezoid
    jmp _start

run_pentagon:
    call draw_pentagon
    jmp _start


handle_invalid_range:
    pop rax
    push rdi

    ; print out invalid option msg
    call print_newline
    mov rdi, invalid_error_msg
    call print_string
    call print_newline
    call print_newline

    pop rdi
    jmp _start



