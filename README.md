### About

Shape‑generation program using NASM, for the couse Integrated Computer Systems. Written in both Assembly and Python.

Overall, there are five shapes within the program :

- Triangle
- Rectangle
- Diamond
- Trapezoid
- Pentagon

My part was generating Pentagon and I was responsible for main files and merging all the codes after each shape is done.

### Example Output

![alt text](image.png)

### Programming Concepts

- Registers & Memory
- Loops & Iteration
- Conditional Branching
- Sys Calls
- Procedures
- Stack

### Notes

This project was developed for an academic assignment.

### Docker & alias i set up that time

Just build using this

```docker
docker compose up -d --build
```

---

to ease daily usage, i set these alias in zshrc

```zsh
# docker assembly for the 1styear/2ndsem
alias asmenter='docker-compose exec assembly bash'
alias asmstart='docker-compose start'
alias asmstop='docker-compose stop'
```

---

This is the cmd to run this assignment

```zsh
nasm -f elf64 utils.asm -o utils.o
nasm -f elf64 main.asm -o main.o
nasm -f elf64 square.asm -o square.o
nasm -f elf64 triangle.asm -o triangle.o
nasm -f elf64 pentagon.asm -o pentagon.o
nasm -f elf64 diamond.asm -o diamond.o
nasm -f elf64 trapezoid.asm -o trapezoid.o

ld -o program main.o utils.o square.o triangle.o pentagon.o diamond.o trapezoid.o
./program
```
