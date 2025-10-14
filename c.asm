includelib	kernel32.lib
includelib	user32.lib

extern		CreateFileA:PROC
extern		GetStdHandle:PROC
extern		WriteConsoleA:PROC
extern		ReadConsoleA:PROC
extern		CloseHandle:PROC
extern		GetLastError:PROC



.CODE
MAIN		PROC
mov		rax, QWORD PTR[rsp] ;mov  QWORD PTR[rsp], rax = unexpected loop
mov		QWORD PTR[rsp + 10h], rax
add		rsp, 8

;Going to make 10 pages. -9500 and below is for calls. I will update what each page holds as I go.


xor		r13, r13
mov		r13, 0ah

pageMaker:
	mov		QWORD PTR[rsp], 0
	mov		QWORD PTR[rsp], 1
	mov		QWORD PTR[rsp], 0
	
	sub		rsp, 1000h
	sub		r13, 1
	cmp		r13, 0
	jnz		pageMaker
	


add		rsp, 0a000h ;back to rsp (aligned already)


;===========================================================================================================================================
;Strings will be put here from -1000 -> -250. Handles: hOut: -8500h hIn: -84f8h
;===========================================================================================================================================

sub		rsp, 1000h

;Enter a path to your file, -1000h -> 0fe1h, 18h chars
mov		[rsp],       BYTE PTR 69
mov		[rsp + 1h],  BYTE PTR 110
mov		[rsp + 2h],  BYTE PTR 116
mov		[rsp + 3h],  BYTE PTR 101
mov		[rsp + 4h],  BYTE PTR 114
mov		[rsp + 5h],  BYTE PTR 32
mov		[rsp + 6h],  BYTE PTR 112
mov		[rsp + 7h],  BYTE PTR 97
mov		[rsp + 8h],  BYTE PTR 116
mov		[rsp + 9h],  BYTE PTR 104
mov		[rsp + 0ah], BYTE PTR 32
mov		[rsp + 0bh], BYTE PTR 116
mov		[rsp + 0ch], BYTE PTR 111
mov		[rsp + 0dh], BYTE PTR 32
mov		[rsp + 0eh], BYTE PTR 121
mov		[rsp + 0fh], BYTE PTR 111
mov		[rsp + 10h], BYTE PTR 117
mov		[rsp + 11h], BYTE PTR 114
mov		[rsp + 12h], BYTE PTR 32
mov		[rsp + 13h], BYTE PTR 102
mov		[rsp + 14h], BYTE PTR 105
mov		[rsp + 15h], BYTE PTR 108
mov		[rsp + 16h], BYTE PTR 101
mov		[rsp + 17h], BYTE PTR 58
mov		[rsp + 18h], BYTE PTR 0
mov		[rsp + 19h], BYTE PTR 0
mov		[rsp + 1ah], BYTE PTR 0
mov		[rsp + 1bh], BYTE PTR 0
mov		[rsp + 1ch], BYTE PTR 0
mov		[rsp + 1dh], BYTE PTR 0
mov		[rsp + 1eh], BYTE PTR 0
mov		[rsp + 1fh], BYTE PTR 0

;/nFile not found, check path/n, -0fe0h -> -0fc1h, 1bh
mov		[rsp + 20h], BYTE PTR 10
mov		[rsp + 21h], BYTE PTR 70
mov		[rsp + 22h], BYTE PTR 105
mov		[rsp + 23h], BYTE PTR 108
mov		[rsp + 24h], BYTE PTR 101
mov		[rsp + 25h], BYTE PTR 32
mov		[rsp + 26h], BYTE PTR 110
mov		[rsp + 27h], BYTE PTR 111
mov		[rsp + 28h], BYTE PTR 116
mov		[rsp + 29h], BYTE PTR 32
mov		[rsp + 2ah], BYTE PTR 102
mov		[rsp + 2bh], BYTE PTR 111
mov		[rsp + 2ch], BYTE PTR 117
mov		[rsp + 2dh], BYTE PTR 110
mov		[rsp + 2eh], BYTE PTR 100
mov		[rsp + 2fh], BYTE PTR 44
mov		[rsp + 30h], BYTE PTR 32
mov		[rsp + 31h], BYTE PTR 99
mov		[rsp + 32h], BYTE PTR 104
mov		[rsp + 33h], BYTE PTR 101
mov		[rsp + 34h], BYTE PTR 99
mov		[rsp + 35h], BYTE PTR 107
mov		[rsp + 36h], BYTE PTR 32
mov		[rsp + 37h], BYTE PTR 112
mov		[rsp + 38h], BYTE PTR 97
mov		[rsp + 39h], BYTE PTR 116
mov		[rsp + 3ah], BYTE PTR 104
mov		[rsp + 3bh], BYTE PTR 10
mov		[rsp + 3ch], BYTE PTR 0
mov		[rsp + 3dh], BYTE PTR 0
mov		[rsp + 3eh], BYTE PTR 0
mov		[rsp + 3fh], BYTE PTR 0

;/nFile found/n, -0fd0 -> -0fc1, 0ch
mov		[rsp + 40h], BYTE PTR 10
mov		[rsp + 41h], BYTE PTR 70
mov		[rsp + 42h], BYTE PTR 105
mov		[rsp + 43h], BYTE PTR 108
mov		[rsp + 44h], BYTE PTR 101
mov		[rsp + 45h], BYTE PTR 32
mov		[rsp + 46h], BYTE PTR 102
mov		[rsp + 47h], BYTE PTR 111
mov		[rsp + 48h], BYTE PTR 117
mov		[rsp + 49h], BYTE PTR 110
mov		[rsp + 4ah], BYTE PTR 100
mov		[rsp + 4bh], BYTE PTR 10
mov		[rsp + 4ch], BYTE PTR 0
mov		[rsp + 4dh], BYTE PTR 0
mov		[rsp + 4eh], BYTE PTR 0 
mov		[rsp + 4fh], BYTE PTR 0

;File is not executable, -0fb0h -> -0f91, 16h
mov		[rsp + 50h], BYTE PTR 70
mov		[rsp + 51h], BYTE PTR 105
mov		[rsp + 52h], BYTE PTR 108
mov		[rsp + 53h], BYTE PTR 101
mov		[rsp + 54h], BYTE PTR 32
mov		[rsp + 55h], BYTE PTR 105
mov		[rsp + 56h], BYTE PTR 115
mov		[rsp + 57h], BYTE PTR 32
mov		[rsp + 58h], BYTE PTR 110
mov		[rsp + 59h], BYTE PTR 111
mov		[rsp + 5ah], BYTE PTR 116
mov		[rsp + 5bh], BYTE PTR 32
mov		[rsp + 5ch], BYTE PTR 101
mov		[rsp + 5dh], BYTE PTR 120
mov		[rsp + 5eh], BYTE PTR 101
mov		[rsp + 5fh], BYTE PTR 99
mov		[rsp + 60h], BYTE PTR 117
mov		[rsp + 61h], BYTE PTR 116
mov		[rsp + 62h], BYTE PTR 97
mov		[rsp + 63h], BYTE PTR 98
mov		[rsp + 64h], BYTE PTR 108
mov		[rsp + 65h], BYTE PTR 101
mov		[rsp + 66h], BYTE PTR 0
mov		[rsp + 67h], BYTE PTR 0
mov		[rsp + 68h], BYTE PTR 0
mov		[rsp + 69h], BYTE PTR 0
mov		[rsp + 6ah], BYTE PTR 0
mov		[rsp + 6bh], BYTE PTR 0
mov		[rsp + 6ch], BYTE PTR 0
mov		[rsp + 6dh], BYTE PTR 0
mov		[rsp + 6eh], BYTE PTR 0
mov		[rsp + 6fh], BYTE PTR 0

;empty, -0f90h -> -0f71h
mov		[rsp + 70h], BYTE PTR 0
mov		[rsp + 71h], BYTE PTR 0
mov		[rsp + 72h], BYTE PTR 0
mov		[rsp + 73h], BYTE PTR 0
mov		[rsp + 74h], BYTE PTR 0
mov		[rsp + 75h], BYTE PTR 0
mov		[rsp + 76h], BYTE PTR 0
mov		[rsp + 77h], BYTE PTR 0
mov		[rsp + 78h], BYTE PTR 0
mov		[rsp + 79h], BYTE PTR 0
mov		[rsp + 7ah], BYTE PTR 0
mov		[rsp + 7bh], BYTE PTR 0
mov		[rsp + 7ch], BYTE PTR 0
mov		[rsp + 7dh], BYTE PTR 0
mov		[rsp + 7eh], BYTE PTR 0
mov		[rsp + 7fh], BYTE PTR 0
mov		[rsp + 80h], BYTE PTR 0
mov		[rsp + 81h], BYTE PTR 0
mov		[rsp + 82h], BYTE PTR 0
mov		[rsp + 83h], BYTE PTR 0
mov		[rsp + 84h], BYTE PTR 0
mov		[rsp + 85h], BYTE PTR 0
mov		[rsp + 86h], BYTE PTR 0
mov		[rsp + 87h], BYTE PTR 0
mov		[rsp + 88h], BYTE PTR 0
mov		[rsp + 89h], BYTE PTR 0
mov		[rsp + 8ah], BYTE PTR 0
mov		[rsp + 8bh], BYTE PTR 0
mov		[rsp + 8ch], BYTE PTR 0 
mov		[rsp + 8dh], BYTE PTR 0
mov		[rsp + 8eh], BYTE PTR 0 
mov		[rsp + 8fh], BYTE PTR 0

;Error 0x, -0f70h -> -0f61h, 8h
mov		[rsp + 90h], BYTE PTR 69
mov		[rsp + 91h], BYTE PTR 114
mov		[rsp + 92h], BYTE PTR 114
mov		[rsp + 93h], BYTE PTR 111
mov		[rsp + 94h], BYTE PTR 114
mov		[rsp + 95h], BYTE PTR 32
mov		[rsp + 96h], BYTE PTR 48
mov		[rsp + 97h], BYTE PTR 120
mov		[rsp + 98h], BYTE PTR 0
mov		[rsp + 99h], BYTE PTR 0
mov		[rsp + 9ah], BYTE PTR 0
mov		[rsp + 9bh], BYTE PTR 0
mov		[rsp + 9ch], BYTE PTR 0
mov		[rsp + 9dh], BYTE PTR 0
mov		[rsp + 9eh], BYTE PTR 0
mov		[rsp + 9fh], BYTE PTR 0

;hex(lowercase letters), -0f00h -> -ef1h, fh
mov		[rsp + 100h], BYTE PTR 48
mov		[rsp + 101h], BYTE PTR 49
mov		[rsp + 102h], BYTE PTR 50
mov		[rsp + 103h], BYTE PTR 51
mov		[rsp + 104h], BYTE PTR 52
mov		[rsp + 105h], BYTE PTR 53
mov		[rsp + 106h], BYTE PTR 54
mov		[rsp + 107h], BYTE PTR 55
mov		[rsp + 108h], BYTE PTR 56
mov		[rsp + 109h], BYTE PTR 57
mov		[rsp + 10ah], BYTE PTR 97
mov		[rsp + 10bh], BYTE PTR 98
mov		[rsp + 10ch], BYTE PTR 99
mov		[rsp + 10dh], BYTE PTR 100
mov		[rsp + 10eh], BYTE PTR 101
mov		[rsp + 10fh], BYTE PTR 102

;GetLastError buffer, -ef0h -> -ed1h, 20h
mov		[rsp + 110h], BYTE PTR 48
mov		[rsp + 111h], BYTE PTR 48
mov		[rsp + 112h], BYTE PTR 48
mov		[rsp + 113h], BYTE PTR 48
mov		[rsp + 114h], BYTE PTR 48
mov		[rsp + 115h], BYTE PTR 48
mov		[rsp + 116h], BYTE PTR 48
mov		[rsp + 117h], BYTE PTR 48
mov		[rsp + 118h], BYTE PTR 48
mov		[rsp + 119h], BYTE PTR 48
mov		[rsp + 11ah], BYTE PTR 48
mov		[rsp + 11bh], BYTE PTR 48
mov		[rsp + 11ch], BYTE PTR 48
mov		[rsp + 11dh], BYTE PTR 48
mov		[rsp + 11eh], BYTE PTR 48
mov		[rsp + 11fh], BYTE PTR 48
mov		[rsp + 120h], BYTE PTR 48
mov		[rsp + 121h], BYTE PTR 48
mov		[rsp + 122h], BYTE PTR 48
mov		[rsp + 123h], BYTE PTR 48
mov		[rsp + 124h], BYTE PTR 48
mov		[rsp + 125h], BYTE PTR 48
mov		[rsp + 126h], BYTE PTR 48
mov		[rsp + 127h], BYTE PTR 48
mov		[rsp + 128h], BYTE PTR 48
mov		[rsp + 129h], BYTE PTR 48
mov		[rsp + 12ah], BYTE PTR 48
mov		[rsp + 12bh], BYTE PTR 48
mov		[rsp + 12ch], BYTE PTR 48
mov		[rsp + 12dh], BYTE PTR 48
mov		[rsp + 12eh], BYTE PTR 48
mov		[rsp + 12fh], BYTE PTR 48

;File is executable, -ed0h -> eb1h, 13h
mov		[rsp + 130h], BYTE PTR 70
mov		[rsp + 131h], BYTE PTR 105
mov		[rsp + 132h], BYTE PTR 108
mov		[rsp + 133h], BYTE PTR 101
mov		[rsp + 134h], BYTE PTR 32
mov		[rsp + 135h], BYTE PTR 105
mov		[rsp + 136h], BYTE PTR 115
mov		[rsp + 137h], BYTE PTR 32
mov		[rsp + 138h], BYTE PTR 101
mov		[rsp + 139h], BYTE PTR 120
mov		[rsp + 13ah], BYTE PTR 101
mov		[rsp + 13bh], BYTE PTR 99
mov		[rsp + 13ch], BYTE PTR 117
mov		[rsp + 13dh], BYTE PTR 116
mov		[rsp + 13eh], BYTE PTR 97
mov		[rsp + 13fh], BYTE PTR 98
mov		[rsp + 140h], BYTE PTR 108
mov		[rsp + 141h], BYTE PTR 101
mov		[rsp + 142h], BYTE PTR 10
mov		[rsp + 143h], BYTE PTR 0
mov		[rsp + 144h], BYTE PTR 0
mov		[rsp + 145h], BYTE PTR 0
mov		[rsp + 146h], BYTE PTR 0
mov		[rsp + 147h], BYTE PTR 0
mov		[rsp + 148h], BYTE PTR 0
mov		[rsp + 149h], BYTE PTR 0
mov		[rsp + 14ah], BYTE PTR 0
mov		[rsp + 14bh], BYTE PTR 0
mov		[rsp + 14ch], BYTE PTR 0
mov		[rsp + 14dh], BYTE PTR 0
mov		[rsp + 14eh], BYTE PTR 0
mov		[rsp + 14fh], BYTE PTR 0

;some control and punctuation chars. will comment them.
mov		[rsp + 150h], BYTE PTR 0   ;\0
mov		[rsp + 151h], BYTE PTR 10  ;\n
mov		[rsp + 152h], BYTE PTR 32  ;space
mov		[rsp + 153h], BYTE PTR 38  ;&
mov		[rsp + 154h], BYTE PTR 40  ;(
mov		[rsp + 155h], BYTE PTR 41  ;)
mov		[rsp + 156h], BYTE PTR 42  ;*
mov		[rsp + 157h], BYTE PTR 44  ;,
mov		[rsp + 158h], BYTE PTR 92  ;\
mov		[rsp + 159h], BYTE PTR 0  
mov		[rsp + 15ah], BYTE PTR 0
mov		[rsp + 15bh], BYTE PTR 0
mov		[rsp + 15ch], BYTE PTR 0
mov		[rsp + 15dh], BYTE PTR 0
mov		[rsp + 15eh], BYTE PTR 0
mov		[rsp + 15fh], BYTE PTR 0


sub		rsp, 8500h ;at -9500 now. we will get handles and move them into -8500h/-84f8h

mov		rcx, -11
call	GetStdHandle
mov		QWORD PTR[rsp + 1000h], rax

mov		rcx, -10
call	GetStdHandle
mov		QWORD PTR[rsp + 1008h], rax

mov		rcx, QWORD PTR[rsp + 1000h]
lea		rdx, [rsp + 8500h] ;-9500 and need a value at -1000h, 8500h differnce
mov		r8,  18h
mov		r9,  0
mov		QWORD PTR[rsp + 32], 0
call	WriteConsoleA

jmp		exit


;will always exit at -9500h
exit:

add		rsp, 9500h ;now +8
sub		rsp, 8 ;now at original

mov		rax, QWORD PTR[rsp + 10h] ;grabbing return addr
mov		QWORD PTR[rsp], rax

ret
MAIN	ENDP
END
