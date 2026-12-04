title SW
model small
.stack 256
.data
ubica db 'AQUI TOY'
solOp   db 'La operacion a realizar es Suma o Resta indique con S o R', '$'
sumaStr db 'Se va a realizar una suma', '$'
restaStr db 'Se va a realizar una resta', '$'
strOpNoReconocida db 'No se reconoce la operacion','$' ; para cuando el comando de op no se reconozca
strOtraOp db 'Quiere realizar otra operacion S/N?','$'
opARealizar db 2,0,' ','$'
otraOp db 2,0,' ','$'; cadena de si se quiere otra op S o N

exCode db 0
.code
start:
mov ax,@data
mov ds,ax
;limpiando pantalla
otraVez:
MOV AH,0FH;		limpia pantalla
INT 10H
MOV AH,0
INT 10H
mov ah,02h
mov dh,9; renglón
mov dl,10; columna
mov bh,00; núm página
int 10H; ubicamos

mov dx, offset solOp ; obteniendo la dir de banner
mov ah,09h
int 21h

; solicitando operacion
mov dx, offset opARealizar
mov ah,0ah
int 21h
mov si,dx
; verificando operacion
mov al,[si+2]
cmp al,'S'
jne resta
; ubicando cursor
mov ah,02h
mov dh,13; renglón
mov dl,10; columna
mov bh,00; núm página
int 10H; ubicamos
; imprimiendo resultado
mov dx, offset sumaStr
mov ah,09h
int 21h
jmp solOtraOp
resta:
cmp al,'R'
jne opNoReconocida
mov ah,02h
mov dh,13; renglón
mov dl,10; columna
mov bh,00; núm página
int 10H; ubicamos
; imprimiendo resultado
mov dx, offset restaStr
mov ah,09h
int 21h
jmp solOtraOp
opNoReconocida:
; ubicando cursor
mov ah,02h
mov dh,13; renglón
mov dl,10; columna
mov bh,00; núm página
int 10H; ubicamos
; imprimiendo resultado
mov dx, offset strOpNoReconocida
mov ah,09h
int 21h
solOtraOp:
; ubicando cursor
mov ah,02h
mov dh,15;renglón
mov dl,10; columna
mov bh,00; núm página
int 10H; ubicamos

jmp sigue
otraVezInter:
jmp OtraVez
sigue:

mov dx, offset strOtraOp ; obteniendo la dir de banner
mov ah,09h
int 21h

; solicitando si se quiere realizar otra operacion
mov dx, offset otraOp
mov ah,0ah
int 21h

; verificando

mov si, offset otraOp
mov al, [si+2]
cmp al,'S'
je otraVezInter
; limpia pantalla
MOV AH,0FH;		limpia pantalla
INT 10H
MOV AH,0
INT 10H


exit:
mov ah,04ch
mov al,[exCode]
int 21h
end Start