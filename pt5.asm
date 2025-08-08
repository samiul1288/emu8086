.model small
.stack 100h
.data 
newline db 13,10,'$' 

.code
start:
mov ax,@data
mov ds,ax

mov cx,4
rows_loop:
mov si,80
star_loop:
mov dl,'*'
mov ah,02h
int 21h
dec si 
jnz star_loop

lea dx,newline
mov ah,09h
int 21h
loop rows_loop
jmp exit

exit:
mov ah,4ch
int 21h
end start 