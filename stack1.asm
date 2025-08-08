.model small
.stack 100h
.data
msg db '? $' 
newline db 13,10,'$'
arr db 100 dup(?)
 .code
 start:
 
 mov ax,@data
 mov ds,ax
 
 lea dx,msg
 mov ah,09h
 int 21h
   
   mov si,0
   mov cx,0
 read_loop:
  mov ah,01h
  int 21h
  
  cmp al,0Dh
  je done_input
  
  mov arr[si],al
  inc si
  inc cx
  jmp read_loop
  
  done_input:
  lea dx,newline
  mov ah,09h
  int 21h
  
  dec si
  print_loop:
  mov dl,arr[si]  
  mov ah,02h
  int 21h
  dec si
  dec cx 
 cmp si,0
 jl exit
 jmp print_loop
 
  exit:
  mov ah,4ch
  int 21h
  end start