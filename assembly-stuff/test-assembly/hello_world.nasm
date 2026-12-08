global _start

section .text
_start:
	mov rax, 1
	mov rdi, 1
	lea rsi, [rsp-0x40]
	mov rbx, "This is "
	mov qword [rsi], rbx
	mov rbx, "a test"
	mov qword [rsi+0x8], rbx
	mov byte [rsi+0xe], 0xa
	mov rdx, 0xf
	syscall

	mov rax, 60
	mov rdi, 0
	syscall

section .data
message db "Hello World!",0xa
len equ $-message
