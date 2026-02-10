# Variáveis para facilitar mudanças
ASM = nasm
SRC = boot/boot.asm
BIN = build/boot.bin
BOCHSRC = .bochsrc

all: clean build run

build:
	mkdir -p build
	$(ASM) -f bin $(SRC) -o $(BIN)

run:
	bochs -f $(BOCHSRC) -q

clean:
	rm -rf build/*.bin build/*.txt
