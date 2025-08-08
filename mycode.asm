.model small
.stack 100h
.data
msg db 'reverse', '$'

.code
main:
    mov ax, @data
    mov ds, ax

    
    lea dx, msg
    mov ah, 09h
    int 21h

    
    mov cx, 0        

ReadLoop:
    mov ah, 01h      
    int 21h
    cmp al, 13       
    je DoneReading

    push ax          
    inc cx           
    jmp ReadLoop

DoneReading:
    
    mov dl, 13       
    mov ah, 02h
    int 21h
    mov dl, 10      
    int 21h

PrintLoop:
    cmp cx, 0
    je DonePrinting

    pop dx          
    mov ah, 02h
    int 21h
    dec cx
    jmp PrintLoop

DonePrinting:
    mov ah, 4Ch
    int 21h

end main
