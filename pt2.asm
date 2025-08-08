.model small
.stack 100h
.data   
msg db 'enter a character:$ '
newline db 13,10,'$'
msg2 db 'uppercase not founs.$'
msg3 db 'uppercase is:$'
.code
start:
mov ax,@data
mov  ds,ax  
mov ah,01h
int 21h
cmp al,'A'
jb exit
cmp al,'Z'
ja exit

lea dx,newline
mov ah,09h
int 21h

lea dx,msg3
mov ah,09h
int 21h

mov dl,al
mov ah,02h
int 21h

exit:
mov ah,4ch
int 21h
end start