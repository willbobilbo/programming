global _start

section .text
_start:
	mov rbx, 'GooseCTF'
	mov qword [rsp-0x50], rbx
	mov rbx, '{Th1s_i5'
	mov qword [rsp-0x48], rbx
	mov rbx, '_N0t_tH3'
	mov qword [rsp-0x40], rbx
	mov rbx, '_fl4g}'
	mov qword [rsp-0x38], rbx
	mov byte [rsp-0x32],0xa
	xor rbx, rbx	

	lea rsi, [rsp-0x50]
	mov rdx, 0x1f	
	call print

	call menu_1
	call menu_2
	call menu_3
	call menu_4
	call menu_5
	
	lea rsi, [rsp-0x50]
	mov rdx, 0x1f	
	call print

	mov rax, 60
	mov rdi, 0
	syscall
menu_1:
	mov rsi, msg1
	mov rdx, msg1_len
	mov byte [rsp-0x3f], 0x30
	call print
	ret
menu_2:
	mov rsi, msg2
	mov rdx, msg2_len
	mov byte [rsp-0x3e], 0x68
	call print
	ret
menu_3:
	mov rsi, msg3
	mov rdx, msg3_len
	mov byte [rsp-0x3d], 0x5f
	call print
	ret
menu_4:
	mov rsi, msg4
	mov rdx, msg4_len
	mov byte [rsp-0x3c], 0x41
	call print
	ret
menu_5:
	mov rsi, msg5
	mov rdx, msg5_len
	mov byte [rsp-0x3b], 0x73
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
msg1 db "Roses are red",0xa
msg1_len equ $-msg1
msg2 db "Violets are blue",0xa
msg2_len equ $-msg2
msg3 db "blah blah blah",0xa
msg3_len equ $-msg3
msg4 db "Fourth Message",0xa
msg4_len equ $-msg4
msg5 db "Fith Message",0xa
msg5_len equ $-msg5
