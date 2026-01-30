IDEAL
MODEL small
STACK 100h
DATASEG
	ByteVarName db ?
	WordVarName dw ?
	DWordVarName dd 4294967295

	msg1 db "guy bracha$"
	msg2 db "GB"

CODESEG
start :
; starting the
	mov ax, @data
	mov ds,ax

; print first name
	lea dx, [msg1]
	mov ah, 9
	int 21h
	
; convert first name
	mov ah, 1
	int 21h
	sub al, 20h
	mov [msg1], al
	
; convert last name
	mov ah, 5
	int 21h
	sub al, 20h
	mov [msg1], al

; GB
; dash	
	mov [byteVarName], '-'
	mov dl, [ByteVarName]
	mov ah,2
	int 21
	
	lea dx [msg2]
	mov ah, 9
	int 21h
	
exit:
	mov ax, 4ch
    int 21h
	
END start