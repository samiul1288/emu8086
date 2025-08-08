.model small
.stack 100h
.data
msg db 'enter hex char :$'
msg2 db 'you tried 3 times $'
newline db 13,10,'$'

.code
start:  
mov ax,@data
mov ds,ax
       mov cx,3
       loop1:
lea dx,msg 
mov ah,09h
int 21h

mov ah,01h
int 21h

cmp al,'0' 

jg nine

nine:

cmp al,'9'
jbe exit
jg AA

AA:
cmp al,'A' 
jg FF

FF:
cmp al,'F'
jbe exit

  lea dx,newline
  mov ah,9
  int 21h
loop loop1 
 print:
   lea dx,msg2
   mov ah,9
   int 21h

exit:
mov ah,4ch 
int 21h
end start

