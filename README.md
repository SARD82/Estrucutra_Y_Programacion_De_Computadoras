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
- 🎮 **Proyecto final:** un juego de laberinto en modo texto con temporizador.
- 📚 **Ejemplos de clase** del profesor: procedimientos, pila, interrupciones, librerías, reloj y saltos.

## 🎮 Proyecto Final: Juego del Laberinto

Juego en modo texto para DOS escrito en ensamblador x86. El jugador (una carita ☻) debe encontrar la salida del laberinto antes de que se acabe el tiempo.

- ⌨️ **Controles:** flechas del teclado para moverse y `ESC` para salir.
- ⏱️ **Temporizador** de 2 minutos en la parte superior de la pantalla.
- 🏁 **Dos finales:** `GANASTE` si llegas a la meta y `FIN DEL JUEGO` si se acaba el tiempo.
- 🧱 **Laberinto de 80 × 22** diseñado primero en Excel (`Borrador.xlsx`) y luego guardado como una matriz en memoria.
- 🧩 **Código modular:** macros (`macrosLB.inc`), constantes (`constLB.inc`) y procedimientos (`procLB.asm`) compilados en una librería con TLIB.
- 🖥️ **Recursos usados:** BIOS (`int 10h`) para el cursor y los colores, DOS (`int 21h`) para leer el teclado y el puerto `60h` para detectar `ESC`.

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

Para el juego del laberinto, desde `asm/Proyecto/`:

```bat
tasm procLB.asm
tlib LIBLB -+procLB
tasm maze.asm
tlink maze,,,LIBLB
maze
```

> Las herramientas de Borland (TASM, TLINK, TD) y los archivos generados (`.OBJ`, `.EXE`, `.MAP`, `.LIB`) no se incluyen en el repositorio.

## 📂 Estructura del Repositorio

```
├── asm/
│   ├── Ejemplos/            # Ejemplos de clase del profesor (ver Créditos).
│   │   ├── Funcione/        # Procedimientos, paso de parámetros y uso de la pila.
│   │   ├── Interrup/        # Interrupciones de DOS.
│   │   ├── Libs/            # Macros, procedimientos externos y librerías con TLIB.
│   │   ├── Reloj/           # Lectura de la hora del sistema.
│   │   └── Saltos/          # Saltos condicionales (menú de suma/resta).
│   ├── Proyecto/            # Juego del laberinto (proyecto final).
│   │   ├── maze.asm         # Programa principal y ciclo del juego.
│   │   ├── procLB.asm       # Procedimientos: dibujar, mover, temporizador.
│   │   ├── macrosLB.inc     # Macros: pantalla, cursor, colores, espera.
│   │   ├── constLB.inc      # Constantes del laberinto y del jugador.
│   │   └── Borrador.xlsx    # Diseño del laberinto.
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

Los programas de la carpeta [`asm/Ejemplos/`](./asm/Ejemplos/) son ejemplos de clase escritos por el profesor **Miguel Israel Barragan Ocampo**, y se incluyen como material de referencia. Algunas macros y procedimientos del juego del laberinto (`gotoxy`, `clrscr`, `initr`, entre otros) están basados en esos ejemplos.

**Facultad de Ingeniería, UNAM** – Ingeniería en Computación.

## 📄 Licencia

Este repositorio fue realizado con fines educativos. Los ejemplos de `asm/Ejemplos/` pertenecen a su autor y no están cubiertos por la licencia de este repositorio. Puedes reutilizar el resto del código siempre y cuando cites la fuente y no lo uses con fines comerciales sin permiso.

Este proyecto está bajo la licencia MIT. Consulta el archivo [LICENSE](./LICENSE) para más detalles.

---
