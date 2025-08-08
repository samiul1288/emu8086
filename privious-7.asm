.model small
.stack 100h
.data
newl db 0dh,0ah,'$'
.code
main proc
    mov ax, @data
    mov ds, ax

    mov ah,2
    mov dl,'?'
    int 21h   

    mov ah,1
    int 21h 
    mov bl,al

    int 21h 
    mov bh,al

    mov ah,9
    lea dx, newl
    int 21h

    cmp bl,bh
    jl print
      
       mov ch,bh
       mov bh,bl
       mov bl,ch
print:
    mov ah,2
    mov dl,bl
    int 21h
    mov dl,bh
    int 21h 
    
   

exit:
    mov ah, 4Ch
    int 21h
main endp
end main