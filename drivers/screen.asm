print_string:
     mov ah, 0x0e 
.loop:
    lodsb           ; Carrega o byte de [SI] em AL e incrementa SI
    cmp al, 0       ; Verifica se chegou no fim da string (byte 0)
    je .done
    int 0x10        ; Interrupção de vídeo do BIOS
    jmp .loop
.done:
    ret
