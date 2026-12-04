; Santiago Duran Rendon
; Aqui hay que hacer Reloj, Limpiar y poner mensaje (QR), 

include constLB.inc ; incluir las constantes

.model small
.286
.data
sixseven equ 60
ten equ 10 ; por si las flies.
.code
; Poniendo publicos los procedimientos para poder linkearlos
public gotoxy
public segT
public contador
public diblab
public movJ

; declaración de procesos.
gotoxy proc ;  igual copy paste del ejemplo de librerias
	mov bp,sp
	add bp,04; valor de renglón son los valores que necesitamos para alcanzarlos la pila.
	mov dh,[bp]
	sub bp,02; valor de columna
	mov dl,[bp]
	mov bh,00; página
	mov ah,02
	int 10h
	ret 4	
gotoxy endp

segT proc ; para sacar el tiempo restante
    mov bl,sixseven
    div bl ; al=minutos, ah=segundos
    xor al,030h ; que trucazo para pasar a caracter la tabla ascci ahorra la chamba (ejemplo del proc strBuild de librerias)
    mov [si+8],al ; acomoda los minutos en su lugar de la cadena
    mov bl,ten ; si lo use xd
    mov al,ah ; moviendo segundos
    xor ah,ah ; ax=segundos
    div bl ; al=decenas, ah=unidades
    xor ax,03030h ; otra vez el trucazo
    mov [si+10],al ; acomoda las decenas en su lugar de la cadena
    mov [si+11],ah ; acomoda las unidades en su lugar de la cadena
    ret
segT endp

contador proc ; para contar caracteres en un string
    push si
    xor cx,cx
    iniCont:
    cmp byte ptr [si],'$' ; comparamos para ver si es igual a '$'
    je salCont ; si es igual salimos
    inc cx ; cx = longuitud del string
    inc si
    jmp iniCont ; si todavia no es igual seguimos contando
    salCont:
    pop si
    ret
contador endp

dibLab proc ; dibuja el laberinto
    mov dh,filaD ; donde empieza el dibujo de las filas, dh=fila
    filaDib: 
    mov dl,colD ; donde empieza el dibujo de las columnas, dl=columna
    colDib:
    mov ah,02h ; opcion 2 para mover el cursor
    mov bh,00h ; pagina 0
    int 10h
    ; detecta cada caracter del laberinto
    mov al,[si]
    cmp al,'#' ; para ver si es una pared
    je pared ; salta si es pared
    cmp al,'M' ; para ver si es la meta
    je meta ; salta a la meta
    mov al,' ' ; si no es la pared o la meta entonces es el pasillo
    mov bl,00h ; color negro los pasillos
    jmp dibuja
    pared: ; 
    mov al,0DBh ; Bloque color pleno solido, caracter grafico asi dice tal cual en la tabla ascii LOL
    mov bl,74h ; igual rojito
    jmp dibuja
    meta: ; 
    mov al,'M' ; la meta
    mov bl,8Ah ; 1000 1010 Parpadea, fondo negro, color verde claro (pasado a hexa con la calculadora de windows)
    dibuja:
    mov ah,09h ; opcion 9 para escribir caracter
    mov bh,00h ; pagina 0
    mov cx,01h ; solo va escribir unas vez cada caracter
    int 10h
    ; ver si ya se pinto cada fila o columna
    inc si ; para avanzar en la matriz
    inc dl
    cmp dl,colD+ancho ; comparamos si es menor para ver si ya terminamos las columnas de esa fila
    jb colDib ; si hay CF=1 y salta
    inc dh ; nos movemos de fila
    cmp dh,filaD+alto ; comparamos si es menor para ver si ya terminamos las filas
    jb filaDib ; si hay CF=1 y salta
    ret
dibLab endp

movJ proc ; mover jugador, etiquetas en ingles por que ya ni se cuales tengo en español
    mov ch,dh ; copiar posicion en fila
    mov cl,dl ; copiar posicion en columna
    cmp al,48h ; saque los scancodes de la tabla de la pagina 84 de los apuntes
    je up
    cmp al,50h
    je down
    cmp al,4Dh
    je right
    cmp al,4Bh
    je left

    up:
    dec ch ; decrece ya que el jugador no empieza en 0,0
    jmp lmts
    down:
    inc ch ; crece ya que el jugador no empieza en 0,0
    jmp lmts
    right:
    inc cl ; crece para la derecha
    jmp lmts
    left:
    dec cl ; decrece para la derecha
    jmp lmts

    lmts: ; limites

    ;bordes
    cmp ch,alto ; Para ver si no se pasa de los bordes superior o inferior ya que no hay paredes
    jae quieto ; salta a quedarse quieto tieso si es >=
    cmp cl,ancho ; Para ver si no se pasa de los bordes laterales ya que no hay paredes
    jae quieto ; salta a quedarse quieto tieso si es >=

    ;paredes, casilla = lab + fila * ancho + columna con esa operacion para sacar la posicion actual
    mov al,ch ; copiar posicion en fila
    mov bl,ancho ; copiar ancho
    mul bl ; ax=fila * ancho
    mov bl,cl ; copiar posicion en columna
    xor bh,bh ; limpiamos bh
    add bx,ax ; bx=casilla de la matriz
    mov al,[si+bx] ; casilla del laberinto
    cmp al,'#' ; para ver si es pared
    je quieto ; si es pared pues se queda quieto

    ; meta
    mov ah,00 ; si es 0 no es la meta
    cmp al,'M'
    jne mover ; si no es se mueve
    mov ah,01

    mover:
    push ax ; aqui esta la comparacion de si es meta o es otra cosa
    push cx ; aqui esta la siguiente posicion

    ; borrar al jugador ya que se duplica 
    add dh,filaD ; pasamos de coordenadas
    add dl,colD
    mov ah,02h ; posicionar cursor
    mov bh,00h ; pagina 0
    int 10h
    mov ah,09h ; escribir caracter con atributo
    mov al,' ' ; espacio = pasillo
    mov bh,00h
    mov bl,00h ; negro otra vez
    mov cx,01h
    int 10h

    ; mover al jugador y dibujarlo
    pop cx ; recuperamos la siguiente posicion
    mov dh,ch ; ahora si, la posicion nueva
    mov dl,cl
    push dx ; guardar la posicion nueva
    add dh,filaD ; a coordenadas
    add dl,colD
    mov ah,02h ; posicionar cursor
    mov bh,00h
    int 10h
    mov ah,09h
    mov al,02h ; carita feliz rellena
    mov bh,00h
    mov bl,0Eh ; amarillo sobre negro
    mov cx,01h
    int 10h
    pop dx ; DH, DL=posicion nueva 

    pop ax ; recuperar AH
    mov al,ah ; AL = 1 si llego a la meta, 0 si no
    ret


    quieto: 
    xor al,al ; si esta en 0 pues no se mueve
    ret
movJ endp

end