.model small
.stack 100h
.data 
msg db 'enter number(1-4):$'
newline db 13,10,'$'
.code
start:
mov ax,@data
mov ds,ax
  lea dx,msg
mov ah,09h
int 21h
mov ah,01h
int 21h
 
sub al,'0'
cmp al,1
je display_o 
cmp al,3
je display_o

cmp al,2 
je display_e
cmp al,4
je display_e
jmp exit

  
display_o: 
lea dx,newline
  mov ah,09h
  int 21h
mov dl,'o'
mov ah,02h
int 21h
jmp exit
display_e:
lea dx,newline
  mov ah,09h
  int 21h
mov dl,'e'
mov ah,02h
int 21h  
jmp exit
exit:
mov ah,4ch
int 21h
end start



