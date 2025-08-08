.model small
.stack 100h
.data
.code
start:
mov ax,@data
mov ds,ax

mov ah,01h 
int 21h
mov bl,al 

mov ah,01h
int 21h 
mov bh,al

cmp bl,bh
ja display_bl

mov dl,bh
 jmp show

display_bl:
mov dl,bl


show:
mov ah,02h
int 21h
mov ah,4ch
int 21h
end start



