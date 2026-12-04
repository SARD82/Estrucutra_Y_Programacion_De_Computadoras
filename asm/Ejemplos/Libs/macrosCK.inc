; resuelve el segmento de datos
initr macro
    mov ax, @data
    mov ds, ax ; resuelve el segmento de datos
    mov es, ax ; el segmento extra lo apuntamos al segmento de datos
endm

; limpia pantalla
clrscr macro
    mov ah, 0FH; limpia pantalla
    int 10h
    mov ah, 0
    int 10h
endm

; omite cursor
cursorOFF macro
    mov ah, 01h
    mov cx, 02607h
    int 10h
endm

; ubica cursor
gotoxyM macro ren, col
    pusha
    mov renglon, ren
    mov columna, col
    push renglon
    push columna
    call gotoxy
    popa
endm

; obteniendo el tiempo
snapTime macro
    mov ah, 02Ch
    int 21h
endm

; construyendo cadena de tiempo
constrCadT macro dirVect
    pusha
    push dirVect
    call strBuild
    popa
endm

; imprmir cadena
impCad macro nomCad
    mov ah, 09
    mov dx, offset nomCad
    int 21h
endm
