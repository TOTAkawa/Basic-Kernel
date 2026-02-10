1. Título e Descrição
   Basikernel v0.1
   Um kernel básico de 16 bits escrito em NASM Assembly para arquitetura x86.

2. O que ele faz (Funcionalidades)
   Bootloader Próprio: Carrega no setor de boot (MBR) com a assinatura 0xAA55.
   Drivers Modulares: Separação de funções de vídeo (screen.asm) e periféricos (mouse.asm).
   Interatividade: Shell básico que realiza o echo de caracteres via interrupção 16h.
   Estabilidade: Gerenciamento de pilha (Stack) e loop de execução estável com hlt.

3. Como rodar (Setup)
   "Desenvolvido em ambiente Ubuntu utilizando Bochs e NASM."
   bash

# Compilação

nasm -f bin boot/boot.asm -o build/boot.bin

# Execução (Requer Bochs configurado)

bochs -f .bochsrc -q
