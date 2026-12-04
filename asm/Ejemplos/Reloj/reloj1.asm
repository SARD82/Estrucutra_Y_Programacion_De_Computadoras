Page 60, 132
Title clk
.model small
.stack 64
.data
diez equ 10
ubica db 'AQUI TOY'
TIEMPO db 'HH:MM:SS:CS','$'
renglon db 12
columna db 33
arrTiempo db 00,00,00,00
.code
Principal   proc far
	mov ax, @data
	mov ds, ax
	mov es, ax	 

	
	anima:
	; int 21h opci�n 2ch Obtener el tiempo del sistema
	mov ah,02ch
	int 21h
	;construyendo arrTiempo  
	mov byte ptr [arrTiempo],ch
	mov byte ptr [arrTiempo+1],cl
	mov byte ptr [arrTiempo+2],dh 
	mov byte ptr [arrTiempo+3],dl
	mov si, offset arrTiempo
	mov di,offset TIEMPO
	;construyendo cadena de tiempo
	mov cx,04
	cadTiempo:
	xor ax,ax
	mov al,[si]
	mov dl,diez
	div dl;separando dígitos
	xor ax,3030h
	mov [di],al
	inc di
	mov [di],ah
	inc di
	inc di 
	inc si 
	loop cadTiempo
	;imprimiendo cadena 
	
		;ubicando cursor
	mov ah,02
	mov dh,renglon
	mov dl,columna
	mov bh,00
	int 10h
	
	mov dx,offset TIEMPO
	mov ah,09 
	int 21h 
	
	in al,60h
	dec al
	jnz anima
	
	mov ah,04ch ; cede el control del programa al sistema operativo
	mov al,0
	int 21h
Principal  endp	
end Principal
