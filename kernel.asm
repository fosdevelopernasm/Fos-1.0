org 0x0000
bits 16

start:
    mov ax, 0x1000
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0xFFFE

    mov ax, 0x0003
    int 0x10

    mov si, logo
    call print_string

    mov si, boot_msg
    call print_string

    jmp shell_loop

%include "shell.asm"
%include "apps/calc.asm"
%include "apps/edit.asm"
%include "apps/guess.asm"

logo db 0x0D, 0x0A
     db '  /\  /\  ', 0x0D, 0x0A
     db ' <  fOS  >', 0x0D, 0x0A
     db '  \/  \/  ', 0x0D, 0x0A, 0

boot_msg db 0x0D, 0x0A, 'fOS v1.0', 0x0D, 0x0A
         db 'Type help', 0x0D, 0x0A, 0