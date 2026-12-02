title "Operaciones con Matrices en Turbo Assembler"
    model small
    stack 256
    dataseg
matriz1 db 04h, 0Ah, 0Bh, 0Ch  ; Matriz 1.
        db 05h, 03h, 0Fh, 09h
        db 03h, 02h, 01h, 00h
        db 00h, 04h, 03h, 0Bh
matriz2 db 03h, 02h, 01h, 0Ah  ; Matriz 2.
        db 0Bh, 0Fh, 01h, 0Ch
        db 0Ah, 0Ah, 01h, 0Ch
        db 0Fh, 0Fh, 0Fh, 0Fh
MAXWELL db 16 dup(0)
MAXWELLT db 16 dup(0)
sumacol db 4 dup(0)
sumaren db 4 dup(0)
sumadia db 00
sumatot db 00
vector1 db 01h, 02h, 0Ah, 0Bh
FARADAY dw 4 dup(0)
HILBERT db 16 dup(0)
AMPERE db 16 dup(1)
BIOSAVAT db 16 dup(2)
FOURIER db 16 dup(3)
LAPLACE db 16 dup(4)
NEWTON db 16 dup(5)
ARISTOTELES db 16 dup(6)
EINSTEIN db 16 dup(7)
PASCAL1 db 16 dup(8)           ; ¿Cómo que PASCAL es una palabra reservada de tasm lol?
LEIBNITZ db 16 dup(9)
    codeseg
start:
    mov ax,@data
    mov ds,ax
    mov cx,16
    mov si,00
suma:
    mov al,[matriz1+si]         ; si Apuntador de la matriz 1.
    add al,[matriz2+si]         ; si Apuntador de la matriz 2 y Suma.
    mov [MAXWELL+si],al         ; Guardar el resultado de la suma en MAXWELL.
    inc si                      ; Mover el apuntador 1.
    loop suma
    nop                         ; nop usados para no perderme en el super debugger.
    mov cx,16
    mov si,00
    mov bl,4
transpuesta:
    mov ax,si
    div bl                      ; ax/bl = si/04, al -> Cociente (renglon), ah -> residuo (columna).
    mov dl,al                   ; Guardar renglon.
    mov al,ah                   ; Mover Columna.
    mul bl                      ; ax = 04 * al (columna).
    add al,dl                   ; al = dl (renglon) + ax (columna * 04).
    mov di,ax                   ; Guardar el indice.
    mov al,[MAXWELL+si]
    mov [MAXWELLT+di],al        ; Guardar la transpuesta.
    inc si
    loop transpuesta
    nop
    mov cx,04
    mov si,00
sumacolumnas:
    mov al,[MAXWELLT+si]
    add al,[MAXWELLT+si+4]      ; al = al + elemento siguiente de su misma columna..
    add al,[MAXWELLT+si+8]
    add al,[MAXWELLT+si+12]
    mov [sumacol+si],al
    inc si
    loop sumacolumnas
    nop
    mov cx,04
    mov si,00
    mov di,00
sumarenglones:
    mov al,[MAXWELLT+si]
    inc si
    add al,[MAXWELLT+si]
    inc si
    add al,[MAXWELLT+si]
    inc si
    add al,[MAXWELLT+si]
    inc si
    mov [sumaren+di],al
    inc di
    loop sumarenglones
    nop
    mov cx,04
    mov si,00
sumadiagonal:
    mov al,[MAXWELLT+si]
    add si,05
    add [sumadia],al
    loop sumadiagonal
    nop
    mov cx,16
    mov si,00
sumatotal:
    mov al,[MAXWELLT+si]
    add [sumatot],al
    inc si
    loop sumatotal
    nop
    mov cx,04
    mov si,00
    mov di,00
multiplicacion:
    mov al,[MAXWELLT+si]
    mul byte ptr [vector1]      ; ax = elemento * vector[n].
    mov bx,ax                   ;bx = acumulador del renglon.
    inc si
    mov al,[MAXWELLT+si]
    mul byte ptr [vector1+1]
    add bx,ax
    inc si
    mov al,[MAXWELLT+si]
    mul byte ptr [vector1+2]
    add bx,ax
    inc si
    mov al,[MAXWELLT+si]
    mul byte ptr [vector1+3]
    add bx,ax
    inc si
    mov [FARADAY+di],bx         ; guardar el resultado del renglon.
    add di,2
    loop multiplicacion
    nop
flipear:
    mov ax,[FARADAY]            ; AX = X1
    mov bx,[FARADAY+6]          ; BX = X4
    mov [FARADAY],bx            ; X1 <- X4
    mov [FARADAY+6],ax          ; X4 <- X1
    mov ax,[FARADAY+2]          ; AX = X2
    mov bx,[FARADAY+4]          ; BX = X3
    mov [FARADAY+2],bx          ; X2 <- X3
    mov [FARADAY+4],ax          ; X3 <- X2
    nop
    mov cx,16
    mov si,00
sumatricez:
    mov al,[AMPERE+si]
    add al,[BIOSAVAT+si]
    add al,[FOURIER+si]
    add al,[LAPLACE+si]
    add al,[NEWTON+si]
    add al,[ARISTOTELES+si]
    add al,[EINSTEIN+si]
    add al,[PASCAL1+si]
    add al,[LEIBNITZ+si]
    mov [HILBERT+si],al
    inc si
    loop sumatricez
    nop
exit:
    mov ah,04ch
    int 21h
    end start