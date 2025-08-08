.model small
.stack 100h
.data
msg db 'the binary of 20 is: $'
.code
start:

mov ax,@data
mov ds, ax
     lea dx,msg
  mov ah,09h
  int 21h
  
mov ax,20
mov cx,0
  
  
convert_binary:
mov dx,0
mov bx,2
div bx

push dx
inc cx
cmp ax,0
jne convert_binary

print_binary:

pop dx
add dl,'0'
mov ah,02h
int 21h
loop print_binary

mov ah,4ch
int 21h
end start