.model small
.stack 100h
.data
msg db '?','$'
                  newline db 13,10,'$'
.code
start:

mov ax,@data
mov ds,ax

lea dx,msg   
mov ah,09h
int 21h

 mov cx,0
 
 readloop:
 mov ah,01h
 int 21h
 cmp al,13
  je doneread 
  push ax
 
 inc cx 
  jmp readloop
 
 doneread: 
 mov dl,13
 lea dx,newline
 mov ah,09h
 int 21h
   
   printloop: 
   cmp cx,0
   je done
   pop ax 
   mov dl,al
   mov ah,02h
   int 21h 
   dec cx
   jmp printloop
   
   done:
   mov ah,4ch
   int 21h
   end start
   
 
 