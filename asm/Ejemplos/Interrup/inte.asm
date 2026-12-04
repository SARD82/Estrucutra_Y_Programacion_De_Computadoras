Page 60, 132
Title interrupciones
.model small
.stack 64
.data
ubica db 'AQUI TOY'
cadRecibida db 10,0,'          '
cadImprimir db 'Hola mundo','$'
.code
Principal   proc far
	mov ax, @data
	mov ds, ax  ; resuelve el segmento de datos
	mov es, ax  ; el segmento extra lo apuntamos al segmentos de datos	
	; implementando interrupciones
	;int 21h opción 08h
	;Entrada de un carácter desde teclado
	mov ah,08
	int 21h
	; int 21h opción 0ah Leer una cadena desde teclado
	mov dx,offset cadRecibida;
	mov ah,0ah
	int 21h
	; int 21h opción 02h Imprimir un carácter por pantalla
	mov dl,39h
	mov ah,02h
	int 21h
	; int 21h opción 09h Imprimir un string a la pantalla
	mov ah,09
	mov dx,offset cadImprimir
	int 21h
	; int 10h opción 02h Posicionar el cursor
	mov ah,02h
	mov dl,40
	mov dh,12
	mov bh,00
	int 10h
	; int 21h opción 2ch Obtener el tiempo del sistema
	mov ah,02ch
	int 21h
	
	mov ah,04ch ; cede el control del programa al sistema operativo
	mov al,0
	int 21h
Principal  endp	
end Principal
