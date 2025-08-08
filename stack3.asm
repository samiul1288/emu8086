.model small
.stack 100h
.data 
l equ 10
msg1 db 'enter 10 charcter: $'
msg db 'reverse :$'
newline db 13,10,'$'
arr  db 10 dup(?)  
.code
start:

mov ax,@data
mov ds,ax

lea dx,msg1
mov ah,09h
int 21h

mov si,0
mov cx,l

input_loop:
mov ah,01h
int 21h
mov arr[si],al 
push ax
inc si
loop input_loop 

mov si,0 
mov cx,l
 
 reverse_loop:
 pop ax
  mov arr[si],al
 inc si
 loop reverse_loop 
 
 lea dx,newline
 mov ah,09h
 int 21h
    mov si,0   
 mov cx,l
 print_loop:
 mov dl,arr[si] 
 mov ah,02h
 int 21h  
 inc si
 loop print_loop
 
 mov ah,4ch
 int 21h
 end start
 
 

