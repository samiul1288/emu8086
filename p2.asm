.model small
.stack 100h
.data
    msg1 db 13,10, 'Enter first digit:$'
    msg2 db 13,10, 'Enter second digit:$'
    msg3 db 13,10, 'Sum is: $'
.code
main:
    mov ax, @data
    mov ds, ax

    ; Prompt for first digit
    lea dx, msg1
    mov ah, 9
    int 21h

    mov ah, 1
    int 21h
    sub al, '0'
    mov bl, al

    ; Prompt for second digit
    lea dx, msg2
    mov ah, 9
    int 21h

    mov ah, 1
    int 21h
    sub al, '0'
    add bl, al

    ; Check if sum < 10
    cmp bl, 10
    jge skip

    ; Show result
    lea dx, msg3
    mov ah, 9
    int 21h

    add bl, '0'       ; Convert to ASCII
    mov dl, bl
    mov ah, 2
    int 21h

skip:
    mov ah, 4ch
    int 21h
end main
