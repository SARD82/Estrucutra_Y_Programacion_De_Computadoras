;Miguel Israel Barragan Ocampo
;24/05/2020 COVID
Page 60, 132
Title funcionamiento stack
.286 
.model small
.stack 64 ; 40h
.data
X  dw  09
Y  dw  08h
Z  dw  02
W  db 0Eh
.code
Principal   proc far
	;org 100h
	assume ; resuelve las direcciones de segmentos
	mov ax, @data
	mov ds, ax
	mov es, ax
	; haciendo uso del stack (pila) de tipo LIFO que se usa para datos temporales y
	; paso de parametros
	; recordar que la pila usa solo PALABRAS
	mov ax,X; poniendo el valor de A en ax -> 16 bits
	push ax; empujando a la pila el valor de la variable que esta en AX
	push Y; empujando el valor de Y
	mov cx,offset Z; obteniendo la direccion de Z
	push cx; empujando a la pila la direccion de Z
	xor ax,ax; limpiando registro ax
	mov al, W; pasando valor de W a la parte baja de AX
	push AX ; empujando el valor de W ajustado una palabra a la pila
	; poniendo en cero las variables
	mov X,0
	mov Y,0
	mov Z,0
	mov W,0
	; recuperando variables
	; sacando valores de la pila en orden
	pop BX; recuperando el valor de W
	mov W,bl
	; de Z metimos a la pila su direccion asi que no podemos recuperar su valor
	pop BX; sacamos la direccion de Z
	pop Y; recuperando el valor de Y
	pop X; recuperando el valor de X
	; ---------- ejercicio que guarda el contenido de los registros y los recupera
	; revision de instrucciones pusha y popa
	mov ax,0AAAAh; cambiando contenido de registros
	mov bx,0BBBBh; 
	mov cx,0CCCCh;
	mov dx,0DDDDh;
	; guardando el contenido de todos los registros
	pusha;
	;limpiando contenido de los registros para probar recuperacion
	xor ax,ax
	xor bx,bx
	xor cx,cx
	xor dx,dx
	; recuperando contenido de los regitros con lo guardado en la pila
	popa;	revisar que registros recupera
	mov ah,04ch
	mov al,0
	int 21h
Principal  endp	
end Principal
