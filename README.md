1# 💻 Basikernel v0.1

A functional, low-level 16-bit basic kernel and custom bootloader written in **NASM Assembly** for the x86 architecture. 

This project demonstrates bare-metal execution, custom hardware drivers, modular code separation, and interactive shell implementation using real-mode BIOS interrupts.

## 🛠️ System Architecture & Features

- **Custom Bootloader (MBR):** Loads directly into the Master Boot Record (first sector) utilizing the standard `0xAA55` boot signature.
- **Modular Drivers Layout:** Complete separation of concerns with dedicated video functions (`screen.asm`) and peripheral integration (`mouse.asm`).
- **Interactive Command Shell:** A basic terminal interface that reads keyboard inputs and handles character echoing via the native BIOS `int 16h` interrupt.
- **System Stability:** Implements manual Stack management and an execution loop with the `hlt` instruction to optimize CPU idle cycles.

## 📦 Project Structure

```text
basikernel/
├── .gitignore          # Blocks build binaries from version control
├── LICENSE             # MIT License
├── README.md           # Documentation
├── .bochsrc            # Bochs emulator configuration file
├── boot/
│   └── boot.asm        # Main assembly source code
├── drivers/
│   ├── screen.asm      # Modular video driver routines
│   └── mouse.asm       # Modular peripheral driver routines
└── build/              # Output directory for compiled image binaries
```

## 🚀 Compilation & Emulation Setup

*Developed and tested inside a Linux environment using the **NASM** compiler and **Bochs** x86 PC emulator.*

### Prerequisites
To build and run this kernel on an Ubuntu/Debian system, install the tools via `apt`:
```bash
sudo apt update && sudo apt install nasm bochs bochs-x
```
*(For Arch Linux systems, use: `sudo pacman -S nasm bochs`)*

### 1. Compilation
Compile the assembly source into a raw, executable boot sector binary:
```bash
nasm -f bin boot/boot.asm -o build/boot.bin
```

### 2. Emulation (Execution)
Launch the kernel inside the hardware emulator using your custom local configuration file:
```bash
bochs -f .bochsrc -q
```

## 📄 License

This hardware-level code is open-source software licensed under the **MIT License**.
