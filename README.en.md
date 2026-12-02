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
- 📁 **Final project** for the course.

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

> The Borland tools (TASM, TLINK, TD) and generated files (`.OBJ`, `.EXE`, `.MAP`) are not included in the repository.

## 📂 Repository Structure

```
├── asm/
│   ├── Proyecto/            # Final course project.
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

**Faculty of Engineering, UNAM** – Computer Engineering.

## 📄 License

This repository was created for educational purposes. You may reuse the code as long as you cite the source and do not use it for commercial purposes without permission.

This project is licensed under the MIT License. See the [LICENSE](./LICENSE) file for more details.

---
