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

	call menu_1
	call menu_15
	call menu_19
	call menu_3
	call menu_7
	call menu_16
	call menu_4
	call menu_10
	call menu_11
	call print_flag
	call menu_12
	call menu_2
	call menu_13
	call menu_20
	call menu_8
	call menu_5
	call menu_6
	call menu_9
	call menu_14
	call menu_17
	call menu_18

	mov rax, 60
	mov rdi, 0
	syscall
menu_1:
	mov rsi, msg1
	mov rdx, msg1_len
	mov byte [rsp-0x3f], 0x30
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
menu_10:
	mov rsi, msg10
	mov rdx, msg10_len
	mov byte [rsp-0x36], 0x31
	call print
	ret
menu_18:
	mov rsi, msg18
	mov rdx, msg18_len
	mov byte [rsp-0x2e], 0x34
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
menu_6:
	mov rsi, msg6
	mov rdx, msg6_len
	mov byte [rsp-0x3a], 0x35
	call print
	ret
menu_19:
	mov rsi, msg19
	mov rdx, msg19_len
	mov byte [rsp-0x2d], 0x67
	call print
	ret
menu_20:
	mov rsi, msg20
	mov rdx, msg20_len
	mov byte [rsp-0x2c], 0x45
	call print
	ret
menu_11:
	mov rsi, msg11
	mov rdx, msg11_len
	mov byte [rsp-0x35], 0x79
	call print
	ret
menu_7:
	mov rsi, msg7
	mov rdx, msg7_len
	mov byte [rsp-0x39], 0x65
	call print
	ret
menu_8:
	mov rsi, msg8
	mov rdx, msg8_len
	mov byte [rsp-0x38], 0x6d
	call print
	ret
menu_14:
	mov rsi, msg14
	mov rdx, msg14_len
	mov byte [rsp-0x32], 0x34
	call print
	ret
menu_15:
	mov rsi, msg15
	mov rdx, msg15_len
	mov byte [rsp-0x31], 0x6e
	call print
	ret
menu_16:
	mov rsi, msg16
	mov rdx, msg16_len
	mov byte [rsp-0x30], 0x47
	call print
	ret
menu_9:
	mov rsi, msg9
	mov rdx, msg9_len
	mov byte [rsp-0x37], 0x62
	call print
	ret
menu_12:
	mov rsi, msg12
	mov rdx, msg12_len
	mov byte [rsp-0x34], 0x5f
	call print
	ret
menu_13:
	mov rsi, msg13
	mov rdx, msg13_len
	mov byte [rsp-0x33], 0x6c
	call print
	ret
menu_17:
	mov rsi, msg17
	mov rdx, msg17_len
	mov byte [rsp-0x2f], 0x75
	call print
	ret
print:
	mov rax, 1
	mov rdi, 1
	syscall

	xor rax, rax
	xor rdi, rdi
	ret
print_flag:
	lea rsi, [rsp-0x48]
	mov rdx, 0x1f	
	call print
	xor rax,rax
	xor rdi,rdi
	ret
section .data
msg1 db "1 "
msg1_len equ $-msg1
msg2 db "2 "
msg2_len equ $-msg2
msg3 db "3 "
msg3_len equ $-msg3
msg4 db "4 "
msg4_len equ $-msg4
msg5 db "5 "
msg5_len equ $-msg5
msg6 db "6 "
msg6_len equ $-msg6
msg7 db "7 "
msg7_len equ $-msg7
msg8 db "8 "
msg8_len equ $-msg8
msg9 db "9 "
msg9_len equ $-msg9
msg10 db "10 "
msg10_len equ $-msg10
msg11 db "11 "
msg11_len equ $-msg11
msg12 db "12 "
msg12_len equ $-msg12
msg13 db "13 "
msg13_len equ $-msg13
msg14 db "14 "
msg14_len equ $-msg14
msg15 db "15 "
msg15_len equ $-msg15
msg16 db "16 "
msg16_len equ $-msg16
msg17 db "17 "
msg17_len equ $-msg17
msg18 db "18", 0xa
msg18_len equ $-msg18
msg19 db "19 "
msg19_len equ $-msg19
msg20 db "20 "
msg20_len equ $-msg20
