# Computer Structure And Programming

**English** | [Versión en español](./README.md)

<table>
  <tr>
    <td align="left" width="33%">
      <img height="200" src="https://imgur.com/rWisYF9.png" alt="UNAM logo rojo">
    </td>
    <td align="center" width="33%">
      <img height="200" src="https://imgur.com/aMA0OpO.png" alt="SARD logo">
    </td>
    <td align="right" width="33%">
      <img height="200" src="https://imgur.com/6ygRxl2.png" alt="FI logo rojo"> 
    </td>
  </tr>
</table>

Activities for the **Computer Structure And Programming (EyPC)** course at the Faculty of Engineering, UNAM.

## 📘 What You'll Find Here:

- 💻 **Assignments** in x86 assembly language (16-bit).
- 🧮 **Matrix operations:** addition, transpose, row, column and diagonal sums, and matrix-vector multiplication.
- ✖️ **Arithmetic instructions:** `mul`, `div`, `imul`, `idiv`, `cbw` and `cwd`.
- 🎮 **Final project:** a text-mode maze game with a countdown timer.
- 📚 **Class examples** by the professor: procedures, stack, interrupts, libraries, clock and jumps.

## 🎮 Final Project: Maze Game

A DOS text-mode game written in x86 assembly. The player (a ☻ smiley face) must find the maze exit before time runs out.

- ⌨️ **Controls:** arrow keys to move and `ESC` to quit.
- ⏱️ **2-minute timer** at the top of the screen.
- 🏁 **Two endings:** `GANASTE` (you win) when reaching the goal and `FIN DEL JUEGO` (game over) when time runs out.
- 🧱 **80 × 22 maze** first designed in Excel (`Borrador.xlsx`) and then stored as a matrix in memory.
- 🧩 **Modular code:** macros (`macrosLB.inc`), constants (`constLB.inc`) and procedures (`procLB.asm`) built into a library with TLIB.
- 🖥️ **Resources used:** BIOS (`int 10h`) for the cursor and colors, DOS (`int 21h`) to read the keyboard, and port `60h` to detect `ESC`.

## 🛠️ Technologies & Applied Concepts

- **x86 Assembly** — Intel 8086 architecture, 16-bit real mode.
- **Turbo Assembler (TASM)** and **Turbo Linker (TLINK)** to assemble and link.
- **Turbo Debugger (TD)** to step through code and inspect registers and memory.
- **`small` memory model:** data, code and stack segments.
- **Addressing modes:** direct, indexed (`si`, `di`) and displacement.
- **`loop`-based iteration** and general-purpose register handling.
- **DOS interrupts** (`int 21h`) to terminate the program.

## ▶️ How to Assemble and Run

The programs run in a DOS environment (for example [DOSBox](https://www.dosbox.com/)) with TASM installed:

```bat
tasm matrices.asm
tlink matrices.obj
td matrices.exe
```

For the maze game, from `asm/Proyecto/`:

```bat
tasm procLB.asm
tlib LIBLB -+procLB
tasm maze.asm
tlink maze,,,LIBLB
maze
```

> The Borland tools (TASM, TLINK, TD) and generated files (`.OBJ`, `.EXE`, `.MAP`, `.LIB`) are not included in the repository.

## 📂 Repository Structure

```
├── asm/
│   ├── Ejemplos/            # Professor's class examples (see Credits).
│   │   ├── Funcione/        # Procedures, parameter passing and stack usage.
│   │   ├── Interrup/        # DOS interrupts.
│   │   ├── Libs/            # Macros, external procedures and TLIB libraries.
│   │   ├── Reloj/           # Reading the system time.
│   │   └── Saltos/          # Conditional jumps (add/subtract menu).
│   ├── Proyecto/            # Maze game (final project).
│   │   ├── maze.asm         # Main program and game loop.
│   │   ├── procLB.asm       # Procedures: drawing, movement, timer.
│   │   ├── macrosLB.inc     # Macros: screen, cursor, colors, delay.
│   │   ├── constLB.inc      # Maze and player constants.
│   │   └── Borrador.xlsx    # Maze design.
│   └── Tareas/              # Assembly programs.
│       ├── imul_e.asm       # Demo of mul, div, imul and idiv.
│       ├── matrices.asm     # 4x4 matrix operations.
│       └── mov.asm          # Basic data declaration example.
├── LICENSE                  # MIT License.
├── README.en.md             # English documentation (this file).
└── README.md                # Spanish documentation.
```

## 👥 Credits

Developed by **Santiago Durán Rendón**.

The programs in the [`asm/Ejemplos/`](./asm/Ejemplos/) folder are class examples written by professor **Miguel Israel Barragan Ocampo**, included as reference material. Some of the maze game's macros and procedures (`gotoxy`, `clrscr`, `initr`, among others) are based on those examples.

**Faculty of Engineering, UNAM** – Computer Engineering.

## 📄 License

This repository was created for educational purposes. The examples in `asm/Ejemplos/` belong to their author and are not covered by this repository's license. You may reuse the rest of the code as long as you cite the source and do not use it for commercial purposes without permission.

This project is licensed under the MIT License. See the [LICENSE](./LICENSE) file for more details.

---
