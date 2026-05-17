prompt db 0x0D, 0x0A, 'fOS> ', 0

shell_loop:
    mov si, prompt
    call print_string

    mov di, cmd_buf
    mov cx, 64
    xor al, al
    rep stosb
    mov di, cmd_buf

.key:
    xor ah, ah
    int 0x16

    cmp al, 0x0D
    je .exec

    cmp al, 0x08
    je .bs

    cmp di, cmd_buf + 63
    jae .key

    stosb
    mov ah, 0x0E
    int 0x10
    jmp .key

.bs:
    cmp di, cmd_buf
    je .key
    dec di
    mov ah, 0x0E
    mov al, 0x08
    int 0x10
    mov al, ' '
    int 0x10
    mov al, 0x08
    int 0x10
    jmp .key

.exec:
    xor al, al
    stosb

    mov ah, 0x0E
    mov al, 0x0D
    int 0x10
    mov al, 0x0A
    int 0x10

    mov si, cmd_buf
    cmp byte [si], 0
    je shell_loop

    mov di, cmd_help
    call strcmp
    jc .do_help

    mov si, cmd_buf
    mov di, cmd_cls
    call strcmp
    jc .do_cls

    mov si, cmd_buf
    mov di, cmd_info
    call strcmp
    jc .do_info

    mov si, cmd_buf
    mov di, cmd_calc
    call strcmp
    jc .do_calc

    mov si, cmd_buf
    mov di, cmd_edit
    call strcmp
    jc .do_edit

    mov si, cmd_buf
    mov di, cmd_guess
    call strcmp
    jc .do_guess

    mov si, msg_bad
    call print_string
    jmp shell_loop

.do_help:
    mov si, msg_help
    call print_string
    jmp shell_loop

.do_cls:
    mov ax, 0x0003
    int 0x10
    mov si, logo
    call print_string
    jmp shell_loop

.do_info:
    mov si, msg_info
    call print_string
    jmp shell_loop

.do_calc:
    call calc_start
    jmp shell_loop

.do_edit:
    call edit_start
    jmp shell_loop

.do_guess:
    call guess_start
    jmp shell_loop

print_string:
    lodsb
    or al, al
    jz .done
    mov ah, 0x0E
    int 0x10
    jmp print_string
.done:
    ret

strcmp:
    push si
    push di
.l:
    mov al, [si]
    mov bl, [di]
    cmp al, bl
    jne .no
    or al, al
    jz .yes
    inc si
    inc di
    jmp .l
.yes:
    pop di
    pop si
    stc
    ret
.no:
    pop di
    pop si
    clc
    ret

cmd_help  db 'help', 0
cmd_cls   db 'cls', 0
cmd_info  db 'info', 0
cmd_calc  db 'calc', 0
cmd_edit  db 'edit', 0
cmd_guess db 'guess', 0

msg_help db 'help cls info calc edit guess', 0x0D, 0x0A, 0
msg_info db 'fOS v1.0', 0x0D, 0x0A, 0
msg_bad  db '?', 0x0D, 0x0A, 0

cmd_buf times 64 db 0