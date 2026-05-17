guess_start:
    mov ah, 0x00
    int 0x1A

    mov ax, dx
    xor dx, dx
    mov bx, 100
    div bx

    mov [secret], dl

    mov byte [attempts], 0

    mov si, guess_msg
    call print_string

.guess_loop:
    mov si, guess_prompt
    call print_string

    xor ah, ah
    int 0x16
    mov bl, al
    mov ah, 0x0E
    int 0x10

    xor ah, ah
    int 0x16
    mov bh, al
    mov ah, 0x0E
    int 0x10

    sub bl, '0'
    sub bh, '0'
    mov al, bl
    mov bl, 10
    mul bl
    add al, bh

    inc byte [attempts]

    cmp al, [secret]
    je .win

    cmp al, [secret]
    jb .higher

    mov si, guess_lower
    call print_string
    jmp .guess_loop

.higher:
    mov si, guess_higher
    call print_string
    jmp .guess_loop

.win:
    mov si, guess_win1
    call print_string

    mov al, [attempts]
    aam
    add ax, 0x3030

    cmp ah, '0'
    je .one_dig

    push ax
    mov al, ah
    mov ah, 0x0E
    int 0x10
    pop ax

.one_dig:
    mov ah, 0x0E
    int 0x10

    mov si, guess_win2
    call print_string
    ret

secret    db 0
attempts  db 0

guess_msg     db 0x0D, 0x0A, 'Guess number 0-99', 0x0D, 0x0A, 0
guess_prompt  db '> ', 0
guess_higher  db 0x0D, 0x0A, 'Higher!', 0x0D, 0x0A, 0
guess_lower   db 0x0D, 0x0A, 'Lower!', 0x0D, 0x0A, 0
guess_win1    db 0x0D, 0x0A, 'Correct! Attempts: ', 0
guess_win2    db 0x0D, 0x0A, 0