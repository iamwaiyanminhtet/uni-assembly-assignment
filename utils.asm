section .data
    newline db 10
    invalid_size_msg db "Invalid size! Please choose within the range.", 10, 0
    thank_you_msg db "Thanks for using the program!", 0
    symbol_msg       db "Enter symbol to draw : ", 0

    menu_text db "+===========================+",10,\
                "|    Shape Generator        |",10,\
                "+===========================+",10,\
                "| 1. Triangle               |",10,\
                "| 2. Square                 |",10,\
                "| 3. Diamond                |",10,\
                "| 4. Trapezoid              |",10,\
                "| 5. Pentagon               |",10,\
                "| 6. Exit                   |",10,\
                "+===========================+",10,\
                "  Choose option: ",0

    color_msg db "+===========================+",10,\
             "|       Choose color        |",10,\
             "+===========================+",10,\
             "| 1. Red                   |",10,\
             "| 2. Green                 |",10,\
             "| 3. Yellow                |",10,\
             "| 4. Blue                  |",10,\
             "| 5. Magenta               |",10,\
             "| 6. Cyan                  |",10,\
             "| 7. White                 |",10,\
             "| 8. Black                 |",10,\
             "+===========================+",10,\
             "  Choose option: ",0

   

    color_black    db 27,"[90m",0
    color_red      db 27,"[91m",0
    color_green    db 27,"[92m",0
    color_yellow   db 27,"[93m",0
    color_blue     db 27,"[94m",0
    color_magenta  db 27,"[95m",0
    color_cyan     db 27,"[96m",0
    color_white    db 27,"[97m",0

    color_reset    db 27,"[0m",0

    invalid_color_msg db "Invalid color! Please choose 1-8.",10,0

     ; color_red      db 27,"[31m",0
    ; color_green    db 27,"[32m",0
    ; color_yellow   db 27,"[33m",0
    ; color_blue     db 27,"[34m",0
    ; color_magenta  db 27,"[35m",0
    ; color_cyan     db 27,"[36m",0
    ; color_white    db 27,"[37m",0

    ; color_reset    db 27,"[0m",0


section .bss
    input_buffer resb 32
    temporary_character resb 1
    symbol_buffer resb 2

section .text
    global print_menu
    global print_string
    global print_newline
    global print_char

    global read_int

    global valid_range
    global get_valid_input
    global get_user_symbol

    global exit_program

    global get_user_color
    global apply_color
    global reset_color_terminal

;---------------------------------------------------------
print_menu:
    mov rdi, menu_text
    call print_string
    ret
;---------------------------------------------------------



;---------------------------------------------------------
; print_string: print a string that ends with 0
; inputs: rdi = pointer to message variable 

; Usage :
    ; msg db "Hello", 0 ; 0 is important

    ; mov rdi, msg
    ; call print_string
;---------------------------------------------------------
print_string:
    push rax
    push rbx
    push rcx
    push rdx
    push rsi
    push rdi

    ; move string to rsi
    mov rsi, rdi    

    ; counter for loop
    mov rdx, 0        

_count_loop:
    ; Read character at the offset
    mov cl, [rsi + rdx]

    ; check the null char or end of string
    cmp cl, 0           
    je _print_now
    inc rdx
    jmp _count_loop

_print_now:
    ; sys_write call
    mov rax, 1   
    ; stdout 
    mov rdi, 1  
    ; rsi and rdx already have a value, so just call syscall        
    syscall             

    pop rdi
    pop rsi
    pop rdx
    pop rcx
    pop rbx
    pop rax
    ret
;---------------------------------------------------------


;---------------------------------------------------------
; print_newline: print a new line,

; Usage :
;   call print_newline
;---------------------------------------------------------
print_newline:
    push rax              
    push rdi
    push rsi
    push rdx

    ; sys_write call for newline
    mov rax, 1              
    mov rdi, 1              
    mov rsi, newline        
    mov rdx, 1              
    syscall

    pop rdx              
    pop rsi
    pop rdi
    pop rax
    ret
; ------------------------------------------



;---------------------------------------------------------
; print_newline: print a single character

; Usage :
;   mov dil, '*'
;   call print_char
;---------------------------------------------------------
print_char:
    push rax                
    push rbx
    push rcx                
    push rdx
    push rsi
    push rdi
    push r11                

    ; get the character from the lowest byte of rdi (dil) and place into temporary_character
    mov [temporary_character], dil   

    ; sys_write call for character
    mov rax, 1              
    mov rdi, 1              
    mov rsi, temporary_character        
    mov rdx, 1              
    syscall

    pop r11
    pop rdi
    pop rsi
    pop rdx
    pop rcx
    pop rbx
    pop rax
    ret
; ------------------------------------------



;---------------------------------------------------------
; read_int: ask input from user
; output : the number user type, stored in rax register

; Usage :
;   call read_int
;---------------------------------------------------------
read_int:
    push rbx
    push rcx
    push rdx
    push rsi
    push rdi

    ; Clear input_buffer
    mov rdi, input_buffer
    mov rcx, 32
    xor al, al
    cld
    rep stosb

    ; Read from stdin
    mov rax, 0
    mov rdi, 0
    mov rsi, input_buffer
    mov rdx, 32
    syscall

    ; Parse input
    mov rsi, input_buffer
    call ascii_to_int

    ; IMPORTANT:
    ; ascii_to_int returns:
    ;   rax = number
    ;   r8  = 1 valid / 0 invalid

    pop rdi
    pop rsi
    pop rdx
    pop rcx
    pop rbx
    ret

; ------------------------------------------


; ------------------------------------------
; this is just a function to use in read_int
; ------------------------------------------
ascii_to_int:
    xor rax, rax
    mov r8, 1                  ; assume valid

.convert_loop:
    xor rbx, rbx
    mov bl, [rsi]

    ; newline
    cmp bl, 10
    je .finished

    ; null terminator
    cmp bl, 0
    je .finished

    ; Check digit
    cmp bl, '0'
    jl .invalid

    cmp bl, '9'
    jg .invalid

    ; Convert ASCII digit to integer
    sub bl, '0'

    imul rax, 10
    add rax, rbx

    inc rsi
    jmp .convert_loop

.invalid:
    xor r8, r8                ; r8 = 0 = invalid

.finished:
    ret



; ------------------------------------------



;---------------------------------------------------------
; get_valid_input: prompt user to get desired input range
; inputs: rdi = pointer to message variable 
;         rsi = min value
;         rdx = max value
; output: rax = validate integer within your specified range or 0 to exit

; Usage :
    ; mov rdi, square_msg
    ; mov rsi, 2   ; min value for the range
    ; mov rdx, 10  ; max value for the range
    ; call get_valid_input
;---------------------------------------------------------
get_valid_input:
    push rbx
    push r12
    push r13

    mov rbx, rdi
    mov r12, rsi
    mov r13, rdx

.input_loop:
    call print_newline

    mov rdi, rbx
    call print_string

    call read_int

    ; Check whether input was actually a number
    cmp r8, 1
    jne .invalid

    ; 0 = go back
    cmp rax, 0
    je .input_done

    ; Check minimum
    cmp rax, r12
    jl .invalid

    ; Check maximum
    cmp rax, r13
    jg .invalid

    ; Valid input
    jmp .input_done

.invalid:
    mov rdi, invalid_size_msg
    call print_string
    jmp .input_loop

.input_done:
    pop r13
    pop r12
    pop rbx

    call print_newline
    ret


;---------------------------------------------------------


;---------------------------------------------------------

; valid_range
; inputs:  rax = value to check
;         rsi = min
;         rdi = max
; output: rax = 1 if valid, 0 if invalid
;
; Usage :
;   
;---------------------------------------------------------

valid_range:
    push rsi
    push rdi

    cmp rax, rsi
    jl .invalid_range

    cmp rax, rdi
    jg .invalid_range

.valid_range:
    mov rax, 1
    jmp .done           ; valid input

.invalid_range:
    mov rax, 0          ; invalid input

.done:
    pop rdx 
    pop rsi
    ret

;---------------------------------------------------------



;---------------------------------------------------------
; get_user_symbol : request a symbol from user
; outputs: rax = ASCII character byte entered by user (zero-extended)

; Usage:
;   call get_user_symbol
;   mov r13, rax            ; Save user symbol in R13
;---------------------------------------------------------
get_user_symbol:
    push r12

    mov rdi, symbol_msg
    call print_string

    ; Read the entire line
    mov rax, 0
    mov rdi, 0
    mov rsi, symbol_buffer
    mov rdx, 32
    syscall

    ; Use only the first character
    movzx rax, byte [symbol_buffer]

    pop r12
    ret


;---------------------------------------------------------
exit_program:

    ; bye msg
    push rdi
    call print_newline
    mov rdi, thank_you_msg
    call print_string
    call print_newline
    call print_newline
    pop rdi

    mov rax, 60        
    xor rdi, rdi
    syscall
    ret
;---------------------------------------------------------


;---------------------------------------------------------
; get_user_color
;
; output: rax = selected color (1-7)
;
; Usage:
;   call get_user_color
;   mov r14, rax
;---------------------------------------------------------

get_user_color:
    push rbx

.ask_again:
    mov rdi, color_msg
    call print_string

    call read_int

    cmp rax, 1
    jl .invalid

    cmp rax, 8
    jg .invalid

    pop rbx
    call print_newline
    ret

.invalid:
    mov rdi, invalid_color_msg
    call print_string
    jmp .ask_again
;---------------------------------------------------------





;---------------------------------------------------------
; apply_color : using ANSI escape codes,  set the terminal text color .
;   
; input : rdi = color number (1-7)
;
; colors:
;   1 = red
;   2 = green
;   3 = yellow
;   4 = blue
;   5 = magenta
;   6 = cyan
;   7 = white
;---------------------------------------------------------

apply_color:

    cmp rdi,1
    je .red

    cmp rdi,2
    je .green

    cmp rdi,3
    je .yellow

    cmp rdi,4
    je .blue

    cmp rdi,5
    je .magenta

    cmp rdi,6
    je .cyan

    cmp rdi,7
    je .white
    
    cmp rdi, 8
    je .black

    ret

.red:
    mov rdi,color_red
    call print_string
    ret

.green:
    mov rdi,color_green
    call print_string
    ret

.yellow:
    mov rdi,color_yellow
    call print_string
    ret

.blue:
    mov rdi,color_blue
    call print_string
    ret

.magenta:
    mov rdi,color_magenta
    call print_string
    ret

.cyan:
    mov rdi,color_cyan
    call print_string
    ret

.white:
    mov rdi,color_white
    call print_string
    ret

.black:
    mov rdi,color_black
    call print_string
    ret
;---------------------------------------------------------



;---------------------------------------------------------
; reset_color_terminal : restore to normal color
;---------------------------------------------------------
reset_color_terminal:
    mov rdi,color_reset
    call print_string
    ret

;---------------------------------------------------------

