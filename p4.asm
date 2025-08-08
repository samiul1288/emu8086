.model small
.stack 100h
.data
msg db 13,10,'enter a digit(1-4):$'
.code
main:

mov ax,@data
mov ds,ax

lea dx,msg
mov ah,9
int 21h

mov ah,1
int 21h

cmp al,'1'
je show_o
cmp al,'3'
je show_o
cmp al,'2'
je show_e
cmp al,'4'
je show_e
jmp exit

show_o:
    mov bl,'o'
    jmp print

show_e:
    mov bl,'e'
    jmp print

print:
    ; Print newline
    mov dl, 0Dh
    mov ah, 2
    int 21h

    mov dl, 0Ah
    mov ah, 2
    int 21h

    ; Now print character from BL
    mov dl, bl
    mov ah, 2
    int 21h

exit:
    mov ah,4ch
    int 21h
end main
