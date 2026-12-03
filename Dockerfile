FROM ubuntu:22.04

# Install assembly tools and a terminal text editor
RUN apt-get update && apt-get install -y \
    nasm \
    binutils \
    nano \
    && rm -rf /var/lib/apt/lists/*

# Add the asmrun shortcut to the shell configuration
RUN echo 'asm32() { local f="${1%.asm}"; nasm -f elf32 "$f.asm" -o "$f.o" && ld -m elf_i386 -o "$f" "$f.o" && ./"$f"; }' >> /root/.bashrc

RUN echo 'asm64() { local f="${1%.asm}"; nasm -f elf64 "$f.asm" -o "$f.o" && ld -o "$f" "$f.o" && ./"$f"; }' >> /root/.bashrc

# Set the default working directory inside the container
WORKDIR /workspace