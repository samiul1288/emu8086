.model small
 .stack 100h
 .data 
 msg db 'the sum is not less then 10$'
 msg1 db 'sum is:$'
 l  db 13,10,'$'
  .code
  start:
  mov ax,@data
  mov ds,ax
  
 mov ah,1
 int 21h 
 sub al,'0'
 mov bl,al 
 
  

 mov ah,1 
 int 21h
 sub al,'0'
 add al,bl  

 
 cmp al,10
 jb print 
 jae print_m
 
print: 

 add al,'0' 
mov dl,al
mov ah,02h
int 21h 
jmp exit

 print_m:
 lea dx,msg
 mov ah,09h
 int 21h
 jmp exit
 
 exit:
 mov ah,4ch
 int 21h  
 end start