global _start
global menu_1

section .text
_start:
	call menu_1
	call menu_2
	call menu_3
	call menu_4
	call menu_5

	lea rsi, [rsp-0x50]
	mov rdx, 0x10	
	call print

	mov rax, 60
	mov rdi, 0
	syscall
menu_1:
	mov rsi, msg1
	mov rdx, msg1_len
	mov byte [rsp-0x40], 0x47
	call print
	ret
menu_2:
	mov rsi, msg2
	mov rdx, msg2_len
	mov byte [rsp-0x40], 0x6f
	call print
	ret
menu_3:
	mov rsi, msg3
	mov rdx, msg3_len
	mov byte [rsp-0x40], 0x6f
	call print
	ret
menu_4:
	mov rsi, msg4
	mov rdx, msg4_len
	mov byte [rsp-0x40], 0x73
	call print
	ret
menu_5:
	mov rsi, msg5
	mov rdx, msg5_len
	mov byte [rsp-0x3f], 0xa
	call print
	ret
print:
	mov rax, 1
	mov rdi, 1
	syscall

	xor rax, rax
	xor rdi, rdi
	ret
section .data
msg1 db "First Message",0xa
msg1_len equ $-msg1
msg2 db "Second Message",0xa
msg2_len equ $-msg2
msg3 db "Third Message",0xa
msg3_len equ $-msg3
msg4 db "Fourth Message",0xa
msg4_len equ $-msg4
msg5 db "Fith Message",0xa
msg5_len equ $-msg5
