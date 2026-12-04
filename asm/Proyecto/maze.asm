; Santiago Duran Rendon
Page 60, 132 ; Para dar formato al .lst 60 lineas por pagina y 132 caracteres por linea.
Title maze
include macrosLB.inc ; incluir las macros
include constLB.inc

.model small
.286
.stack 256
.data
tiempo db 'TIEMPO: M:SS','$' ; Para poner el tiempo restante.
finalM db 'FIN DEL JUEGO','$'
finalB db 'GANASTE','$'
instruc db 'MOVERSE: Flechas del teclado   |   PRESIONA ESC PARA SALIR','$' ; 58 caracteres, tendrian que quedar 11 de cada lado para estar centrado
linea db 80 dup ('-'),'$' ; separador entre el tiempo y el laberinto
renglon dw 00
columna dw 00
segRest db 120 ; Segundos que quedan
vueltas db 0 ; vueltas
; como ya tenia el laberinto hecho en excel una formulita para generar cada fila y nada mas copiar y pegar
lab db '     # #                                                    #  #          #   # '
    db ' ### # # ####################### ##### #################### ## # ########  # #  '
    db ' #   # #         #   # #   #     # #   #       #      #          #       #     #'
    db '## # # # ## # ###### #   #   # #      #  ############ ##### ######## #######  # '
    db '   # # # #  # #    # ######### #### # # #                                   # # '
    db '## # # # #### # # #  #       #    # # #   ###### #### ##### ### # # # ### # # # '
    db '   # # #        # # ## # ######## #######      #    # #   # # ######### # # # # '
    db '#### # ######## # #  # # #      # #     # ####  ##### # ### # #       # # # ##  '
    db 'I    # #      # #### # ### ## # # # # # #     #    #  #     # # ##### # # #    #'
    db ' ### # ## #####      #   # #  # ### # # # ### ### #  ## ### # # #   # # # # # # '
    db ' # # #        # ###### # # ####     ### #   # #   # # # # # # # # # # # # # #   '
    db '   # #### ### # #      ###   # ### ## #M# # #  ###  #   # # # # # ### # # # # ##'
    db ' # #    # #   # ####  ##   # #  #  #   ## # ###   # # # # # # # #     # # # # # '
    db ' # # # ## # ###   #      # #   # # # #    #     ### # #   # # # ####### # # # # '
    db '   # # #  # # # ########## # ### ######## ######    #  #### # # # # # # ### #   '
    db ' # # #   ## # # #       ##                      ###  #    #                 # # '
    db '#### #####  # # # #####  ###### ##### ### # # #    #  ### # #### ### ## ####  # '
    db '       #   ## # # #    # #    # #   # # # ##  ##### # # # # #  #   ###  #   ### '
    db ' ### # ###### #   # ## #   ## #   ### # # #  #   #  ### # #  #  ###    ## #   # '
    db '##   #        # ###  ### # #  ###     # #   #  # # #       #  #     # #   # # # '
    db ' # # ##########   ## # ### ##    ###### # ###### # ########################## ##'
    db '   #            #    #     #            #                                       '
jugador db 02h,'$' ; Inicio de texto asi dice en la tabla ascii jajaja pero es una carita feliz
filaP db filaJ ; fila del player traida de las contantes 
colP db colJ ; columna del player traida de las contantes

.code
Principal proc
; declaracion de procedimientos externos
    extrn gotoxy:proc, segT:proc, contador:proc, dibLab:proc, movJ:proc

    initr ; macro resuelve seg data
    clrscr ; macro limpiar pantalla
    cursorOFF ; macro remover el cursor

    gotoxyM 1,0 ; para imprimir separador
    impCadC linea,74h ;  imprimir separador

    mov si,offset lab ; para recorrer todo el laberinto
    pusha
    call dibLab ; para imprimir todo el laberinto
    popa

    gotoxyM filaD+filaJ,colD+colJ
    impCadC jugador,0Eh  ; 0000 1110 fondo negro, color amarillo (pasado a hexa con la calculadora de windows)

    laberint:
    gotoxyM 24,11 ; para imprimir instrucciones
    impCadC instruc,74h ;  imprimir instrucciones
    in al,60h; obten lo pulsado en el puerto de HW 60h (60h es el teclado)
	dec al; si ESC pulsado = 1 al = 1 -1 = 0
    jnz teclas ; sallta a las teclas
    jmp fin ; sale hasta que el jugador presiona esc

    teclas: ;detectar teclas
    mov ah,0Bh ; opcion 0B status del teclado
    int 21h
    cmp al,00h ; si no hay tecla al=00
    jz sigueJuego ; salta si el resultado es 0
    mov ah,08h ; opcion 08 entrada de un caracter desde teclado
    int 21h ; al=tecla
    cmp al,00 ; para ver si no es una tecla random
    jnz sigueJuego ; si se presiona una tecla random va a ser diferente de 0 entonces la ignoramos
    mov ah,08h ; opcion 08 entrada de un caracter desde teclado
    int 21h ; al=tecla flechita

    ; mover al jugador
    mov dh,filaP ; para modificar variable de fila del jugador
    mov dl,colP ; para modificar variable de columna del jugador
    mov si,offset lab ; para recorrer la matriz el laberinto
    call movJ
    mov filaP,dh ; guardar la nueva posición del jugador en la fila
    mov colP,dl ; guardar la nueva posición del jugador en la columna
    cmp al,01 ; ver si es igual a 1 ya que 1 es la meta
    jne sigueJuego ; no alcanza el salto hasta el final qeu fuera de rango dice
    jmp finB ; ir al final de ganar

    sigueJuego:
    espera ; esperamos los 50 milisegundos
    inc vueltas ; sumamos una vuelta para ver si pasa un segundo ya que 50 * 20 = 1,000 [ms] = 1 [seg]
    cmp vueltas, 20 ; Compara y modifica las banderas CF y ZF, CF=1 si hay carry
    jae pasoSeg ; esto lo agregue despues de agregar todo lo demas de codigo, antes era jb laberint (solo salta si CF = 1, ya) pero al ensamblar ya estaba fuera de rango, salta si es mayor
    jmp laberint ; para arreglar el fuera de rango
    pasoSeg:
    mov vueltas,00000000 ; reinicio vueltas

    xor ax,ax ; ax=00
    mov al,segRest ; moviendo el tiempo a un registro (se comparte en todo ya que estan en la cpu) para usarlo mejor en un procedimiento.
    mov si, offset tiempo ; para recorrer la cadena
    pusha
    call segT ;llamada para acomodar el tiempo
    popa
    gotoxyM 0,33 ; ubicando el cursor en la mitad parte superior de la pantalla (tomando en cuenta que la mitad de la cadena de caracteres debe de estar a la mitad, si no se recorre, la mitad es 79/2=39, 13/2=6, 39-6=33)
    impCadC tiempo,74h ; imprimiendo el tiempo restante (rojo con fondo blanco 01110100 pasado con calculadora de windows, no es blanco es gris perro le da el toque)
    dec segRest ; restamos un segundito

    cmp segRest, 0 ; comparando si es igual a cero
    je finM ; solo salta si ZF = 1
    jmp laberint ; Salta si todavia no se acaba el tiempo

    finM:
    clrscr ; limpiar pantalla
    cursorOFF ; quitar cursor
    gotoxyM 11,33 ; nos movemos a la mitad de la pantalla
    impCadC finalM,74h ; imprime el final malo
    jmp fin 

    finB:
    clrscr ; limpiar pantalla
    cursorOFF ; quitar cursor
    gotoxyM 11,36 ; nos movemos a la mitad de la pantalla
    impCadC finalB,0Ah ; imprime el final bueno (verde con fondo negro 00001010 pasado con calculadora de windows)
    jmp fin

    fin: ; copy paste del ejemplo de librerias
    gotoxyM 24,11 ; para imprimir instrucciones
    impCadC instruc,74h ;  imprimir instrucciones
    in al,60h; obten lo pulsado en el puerto de HW 60h (60h es el teclado)
	dec al; si ESC pulsado = 1 al = 1 -1 = 0
    jnz fin ; sale hasta que el jugador presiona esc
    clrscr ; limpiar pantalla
    mov ah,04ch ; cede el control del programa al sistema operativo
	mov al,0
    int 21h

Principal endp

end Principal