calc_start:
    mov si, calc_msg
    call print_string

    mov ah, 0x00
    int 0x16
    sub al, '0'
    mov bl, al

    mov si, calc_op
    call print_string

    mov ah, 0x00
    int 0x16
    mov bh, al

    mov si, calc_op
    call print_string

    mov ah, 0x00
    int 0x16
    sub al, '0'
    mov cl, al

    cmp bh, '+'
    je .add
    cmp bh, '-'
    je .sub

    mov si, calc_err
    call print_string
    ret

.add:
    add bl, cl
    jmp .show
.sub:
    sub bl, cl
.show:
    mov si, calc_res
    call print_string
    add bl, '0'
    mov al, bl
    mov ah, 0x0E
    int 0x10
    mov al, 0x0D
    int 0x10
    mov al, 0x0A
    int 0x10
    ret

calc_msg db 'Calc: num1 op num2', 0x0D, 0x0A, 0
calc_op  db ' ', 0
calc_res db ' = ', 0
calc_err db 'Invalid op', 0x0D, 0x0A, 0