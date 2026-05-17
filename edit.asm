edit_start:
    mov si, edit_msg
    call print_string

    mov di, edit_buf
    mov cx, 256

.edit_loop:
    mov ah, 0x00
    int 0x16

    cmp al, 0x0D
    je .finish
    cmp al, 0x08
    je .bs

    cmp cx, 0
    je .edit_loop
    stosb
    dec cx
    mov ah, 0x0E
    int 0x10
    jmp .edit_loop

.bs:
    cmp di, edit_buf
    je .edit_loop
    dec di
    inc cx
    mov ah, 0x0E
    mov al, 0x08
    int 0x10
    mov al, ' '
    int 0x10
    mov al, 0x08
    int 0x10
    jmp .edit_loop

.finish:
    mov byte [di], 0
    mov si, edit_saved
    call print_string
    ret

edit_msg   db 'Editor (Enter to save):', 0x0D, 0x0A, 0
edit_saved db 0x0D, 0x0A, 'Saved.', 0x0D, 0x0A, 0
edit_buf   times 256 db 0