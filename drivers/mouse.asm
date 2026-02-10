; Driver de Mouse Básico para Basikernel (Modo Real)

init_mouse:
    pusha
    ; Passo 1: Habilitar o dispositivo auxiliar (mouse)
    mov ax, 0xC200
    mov bh, 0x01         ; 0x01 = Habilitar
    int 0x15
    jc .error            ; Carry flag set = erro

    ; Passo 2: Definir a taxa de amostragem (Sample Rate)
    mov ax, 0xC203
    mov bh, 0x64         ; 100 pacotes por segundo
    int 0x15

    ; Passo 3: Inicializar o mouse (Reset/Initialize)
    mov ax, 0xC205
    mov bh, 0x03         ; Resolução (3 para 8 contagens/mm)
    int 0x15
    
    popa
    ret

.error:
    ; Opcional: imprimir mensagem de erro de inicialização
    popa
    ret
