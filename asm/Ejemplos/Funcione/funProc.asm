;Miguel Israel Barragan Ocampo
;24/05/2020 COVID
Page 60, 132
Title llamadas a procedimientos_paso de parametros por valor y por referencia
inicia macro
	assume ; resuelve las direcciones del segmento de codigo y otros pq esta dentro de un proc
	mov ax, @data
	mov ds, ax
	mov es, ax
endm
.386
.model small
.stack 64
.data
X  dw  09
Y  dw  08h
Z  dw  02
W  dw 0Eh
.code
Principal   proc far
	inicia
	; preparando para hacer llamada a procedimiento suma hara suma de X + Y 
	; el resultado lo dejara en Z por referencia y en W por valor
	push X; pasando parametro X por valor
	mov dx, offset Y ; obteniendo direccion de Y
	push dx; pasando parametro por referencia, es decir su direccion de Y
	mov dx, offset Z ; obteniendos direccion de Z
	push dx; pasando parametro por referencia, es decir direccion de Z
	push W; pasando W por valor
	call suma ; llamando procedimiento suma
	; limpiando pila
	pop W; asignando valor de la suma a W
	pop ax; sacando valor de la pila que es la dir de Z, ya no es util
	pop ax; sacando valor de la pila que es la dir de Y, ya no es util
	pop ax; sacando valor de de la pila que es el valor de X que ya no es util
	mov ah,04ch
	mov al,0
	int 21h
Principal  endp	

suma proc
	mov bp,sp; poniendo apuntador bp en sp, sp no hay que moverlo, no perder referencia
	add bp,08; apuntando a valor de X
	mov ax,[bp]; obteniendo el contenido de lo que apunta bp que es el valor de X
	dec bp
	dec bp
	mov si,[bp]; obteniendo la direccion de Y y pasandolo a un registro indice
	; esto es porque esta variable se paso por referencia
	add ax,[si]; realizando suma de X que esta en AX y el contenido de lo que apunta si
	; que es el valor de Y
	; asignando valor de la suma a la variable Z que fue pasada por referencia
	mov si,[bp-4]; obteniendo direccion de Z en si
	mov [si],ax; asignando suma al contenido de lo que apunta si que es la dir de Z
	; asignando valor de la suma por valor a W
	mov [bp-6],ax; valor de la suma a la pila donde empujamos W por valor
	ret
suma endp

end Principal
