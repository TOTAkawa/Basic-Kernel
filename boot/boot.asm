[org 0x7c00] 
xor ax, ax      ; Limpa AX
mov ds, ax      ; Data Segment em 0
mov es, ax      ; Extra Segment em 0
mov ss, ax      ; Stack Segment em 0
mov sp, 0x7C00  ; Pilha cresce para baixo a partir de 0x7C00 (seguro)

%include "drivers/screen.asm"
%include "drivers/mouse.asm"

start:
    mov al, 'B'
    call clear_screen   ; Limpa o lixo do BIOS
    call print_char
    call init_mouse
    mov si, msg_boot    ; Aponta para a mensagem

main_loop:
    mov ah, 0x00       ; Espera uma tecla
    int 0x16           ; Interrupção de Teclado
    
    mov ah, 0x0E       ; Mostra a tecla na tela
    int 0x10           ; Interrupção de Vídeo
    
    jmp main_loop      ; Volta e espera a próxima tecla (Roda para sempre)
    
    msg db 'Basikernel v0.1 Carregado!', 0

times 510-($-$$) db 0
dw 0xAA55