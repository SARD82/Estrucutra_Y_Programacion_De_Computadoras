;=-=-
; Ubica el cursor con renglón, columna
;=-=-
.model small
.data
ten equ 10 ; Es una constante simbólica. equ le dice a tasm: "cada vez que veas ten vale 10".
.code
public gotoxy
public strBuild
; declaración del proceso
gotoxy proc
	mov bp,sp
	add bp,04; valor de renglón
	mov dh,[bp]
	sub bp,02; valor de columna
	mov dl,[bp]
	mov bh,00; página
	mov ah,02
	int 10h
	ret 4	
gotoxy endp

strBuild proc
mov bp,sp
add bp,02; vectorTiempo
mov cx,04
mov di,[bp]
cast:	
	xor ax,ax
	mov al,[di]
	mov bl,ten
	div bl;
	xor ax,03030h; obteniendo código ascii más significativo
	mov [si],al
	inc si 
	mov [si],ah
	inc si
	inc si
	inc di
	loop cast
	ret 2
strBuild endp


end
