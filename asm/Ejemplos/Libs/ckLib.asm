Page 60, 132 ; para el reporte del .lst da formato como si fueran hojas a imprimirse 60 líneas por página, 132 caracteres por línea.
Title real time
include macrosCK.inc 
; hace uso de los archivos unproc.obj y yolotl.lib <- unproc.obj
; ensambla tasm /zi ckLib.asm /l y tasm /zi unproc.asm /l 
; enlaza tlink ckLib unproc 
; genera librería como tlib /E yolotl -+ unproc
; ensambla tlink ckLib ,,,yolotl
.model small
.286
.stack 64
.data
ten equ 10
ubica db 'AQUI TOY'
tiempo db 'HH:MM:SS:CS','$'
renglon dw 00
columna dw 00
vectorTiempo db 00, 00, 00 ,00
arr dw 7 dup (0F03Ah)

.code
Principal   proc far
; declaración de procedimientos externos
extrn gotoxy:proc, strBuild:proc
	initr
	mov al, byte ptr [arr+07]
	mov Word ptr [di], word ptr ax
	clrscr ; Limpiar pantalla
	cursorOff ; remover el apuntador
	anima:
	gotoxyM 11,34 ; ubicando cursor en la mitad de la pantalla
	snapTime ; obteniendo el snapshot de tiempo
	mov si, offset tiempo
	
	; === ch -> hora cl -> min dh -> seg dl -> cs ===
	;cast de número a cadena
	;hora
	mov vectorTiempo,ch
	mov vectorTiempo+1,cl
	mov vectorTiempo+2,dh
	mov vectorTiempo+3,dl
	mov di, offset vectorTiempo
	constrCadT di
	; imprimiendo tiempo
	impCad tiempo
	in al,60h; obten lo pulsado en el puerto de HW 60h (60h es el teclado)
	dec al; si ESC pulsado = 1 al = 1 -1 = 0
	jnz anima
	; Limpiar pantalla
	clrscr
	
	mov ah,04ch ; cede el control del programa al sistema operativo
	mov al,0
	int 21h
Principal  endp	





end Principal
