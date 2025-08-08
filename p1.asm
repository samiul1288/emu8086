 .model small
 .stack 100h
 .data 
 msg db 'Enter a character:$' 
 outmsg db 13,10, 'Converted Character:$'
 .code
 
 main:
 
 mov ax,@data
 
 mov ds,ax
 
 lea dx,msg
 mov ah,9
 int 21h
 
  mov ah,1
  int 21h
  mov bl,al
  
  cmp bl,'A'
  jl n_l
  cmp bl,'Z'
  jle u_t_l
    cmp bl,'a'
   jl n_l
   cmp bl ,'z'
   jle l_t_u
   jmp n_l
     
   n_l:
   jmp display  
     
  u_t_l:
  add bl,32
  jmp display
  
  l_t_u:
  sub bl,32
  jmp display
  
  display:
  lea dx,outmsg
  mov ah,9
  int 21h
  
  mov dl,bl
  mov ah,2
  int 21h
  
  mov ah,4ch
  int 21h
  end main
   
   