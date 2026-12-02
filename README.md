# Estructura Y Programación De Computadoras

[English version](./README.en.md) | **Español**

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

Actividades de la materia **Estructura Y Programación De Computadoras (EyPC)** de la Facultad de Ingeniería, UNAM.

## 📘 Aquí Podrás Encontrar:

- 💻 **Tareas** en lenguaje ensamblador x86 (16 bits).
- 🧮 **Operaciones con matrices:** suma, transpuesta, sumas por renglón, columna y diagonal, y multiplicación matriz-vector.
- ✖️ **Instrucciones aritméticas:** `mul`, `div`, `imul`, `idiv`, `cbw` y `cwd`.
- 📁 **Proyecto** final de la materia.

## 🛠️ Tecnologías y conceptos aplicados

- **Ensamblador x86** — Arquitectura Intel 8086, modo real de 16 bits.
- **Turbo Assembler (TASM)** y **Turbo Linker (TLINK)** para ensamblar y enlazar.
- **Turbo Debugger (TD)** para ejecutar paso a paso e inspeccionar registros y memoria.
- **Modelo de memoria `small`:** segmentos de datos, código y pila.
- **Modos de direccionamiento:** directo, indexado (`si`, `di`) y con desplazamiento.
- **Ciclos con `loop`** y manejo de registros de propósito general.
- **Interrupciones de DOS** (`int 21h`) para terminar el programa.

## ▶️ Cómo ensamblar y ejecutar

Los programas se ejecutan en un entorno DOS (por ejemplo [DOSBox](https://www.dosbox.com/)) con TASM instalado:

```bat
tasm matrices.asm
tlink matrices.obj
td matrices.exe
```

> Las herramientas de Borland (TASM, TLINK, TD) y los archivos generados (`.OBJ`, `.EXE`, `.MAP`) no se incluyen en el repositorio.

## 📂 Estructura del Repositorio

```
├── asm/
│   ├── Proyecto/            # Proyecto final de la materia.
│   └── Tareas/              # Programas en ensamblador.
│       ├── imul_e.asm       # Demostración de mul, div, imul e idiv.
│       ├── matrices.asm     # Operaciones con matrices de 4x4.
│       └── mov.asm          # Ejemplo básico de declaración de datos.
├── LICENSE                  # Licencia MIT.
├── README.md                # Documentación en español (este archivo).
└── README.en.md             # Documentación en inglés.
```

## 👥 Créditos

Desarrollado por **Santiago Durán Rendón**.

**Facultad de Ingeniería, UNAM** – Ingeniería en Computación.

## 📄 Licencia

Este repositorio fue realizado con fines educativos. Puedes reutilizar el código siempre y cuando cites la fuente y no lo uses con fines comerciales sin permiso.

Este proyecto está bajo la licencia MIT. Consulta el archivo [LICENSE](./LICENSE) para más detalles.

---
