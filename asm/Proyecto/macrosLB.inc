; Santiago Duran Rendon
; Aqui hay que hacer la historia, Instrucciones, 

; Resuelve el segmento de datos copy paste del ejemplo de librerias xd 
initr macro
    mov ax,@data
    mov ds,ax ; resuelve el segmento de datos
    mov es,ax ; el segmento extra lo apuntamos al segmento de datos
endm

; limpiar pantalla igual copy paste del ejemplo de librerias
clrscr macro
    mov ah,0FH; limpia pantalla
    int 10h
    mov ah, 0
    int 10h
endm

; omite cursor para quitarlo al momento de jugar, igual copy paste del ejemplo de librerias
cursorOFF macro
    mov ah,01h
    mov cx,02607h
    int 10h
endm

; ubica cursor. Para poder escribir donde deberia de ir el tiempo, el laberinto y las instrucciones. igual copy paste del ejemplo de librerias
gotoxyM macro ren, col
    pusha
    mov renglon, ren
    mov columna, col
    push renglon
    push columna
    call gotoxy ; 
    popa
endm

; Esperar (1 milisegundo [ms] = 1,000 microsegundos [us]) 50 milisegundos = 50,000 microsegundos usando la calculadora de windows es igual a C350
espera macro
    pusha 
    mov ah,86h ; opcion 86 CX:DX almacenan el tiempo en microsegundos
    mov cx,0000h ; parte alta
    mov dx,0C350h ; parte baja, recordar empezar con 0 si no lo lee como variable :,(
    int 15h ; interrupcion para esperar la de las instrucciones :)
    popa
endm

; imprmir cadena con color y fondo.
impCadC macro nomCad, color
    pusha
    mov si,offset nomCad
    call contador ; contamos la longuitud de la cadena
    mov ah,09
    mov al, ' ' ; para pintar el fondo
    mov bh,00h ; pagina 0
    mov bl,color ; paso los colores a hexa con calculadora de windows
    int 10h
    mov ah,09 ; imprmir cadena. igual copy paste del ejemplo de librerias
    mov dx,offset nomCad
    int 21h
    popa
endm