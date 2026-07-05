;______________________________________.
;a2h.txt
;____  ___ ______   ________
;\   \/  //  __  \ /  _____/
; \     / >      </   __  \     _
; /     \/   --   \  |__\  \   -:os
;/___/\  \______  /\_____  / [.]/
;      \_/      \/       \/  {}-{}
;by justz
;_____________________________________.
;Introduction
;A x86 16-bit *.com program that
;outputs a ascii to hex chart
;_____________________________________.
;To Compile Input: 
;nasm -f bin a2h.asm -o a2h.com
;_____________________________________.
;Program Flow:
;input: a2h
;output: hex to ascii chart
;_____________________________________.
;Works On
;JOS (my os)| works
;DOSBox     | works
;WinXP      | works
;Win7 32-bit| works
;_____________________________________.
;data segment**************************

;setup entry point (segment address)
org 100h    

;jump over data to the main funcion
jmp main

a2hc:
db ' ----------------------------------- Hex To ASCII Chart------------------------ ' 
db '|00:null 16:',16h,'   2C:',2ch,'  42:',42h,'  58:',58h,'  6E:',6eh,'  84:',84h,'  9A:',9ah,'  B0:',0xb0,'  C6:',0xc6,'  DC:',0xdc,'  F2:',0xf2,'     |'
db '|01:',01,'    17:',17h,'   2D:',2dh,'  43:',43h,'  59:',59h,'  6F:',6fh,'  85:',85h,'  9B:',9bh,'  B1:',0xb1,'  C7:',0xc7,'  DD:',0xdd,'  F3:',0xf3,'     |'
db '|02:',02,'    18:',18h,'   2E:',2eh,'  44:',44h,'  5A:',5ah,'  70:',70h,'  86:',86h,'  9C:',9ch,'  B2:',0xb2,'  C8:',0xc8,'  DE:',0xde,'  F4:',0xf4,'     |'
db '|03:',03,'    19:',19h,'   2F:',2fh,'  45:',45h,'  5B:',5bh,'  71:',71h,'  87:',87h,'  9D:',9dh,'  B3:',0xb3,'  C9:',0xc9,'  DF:',0xdf,'  F5:',0xf5,'     |'
db '|04:',04,'    1A:',1ah,'   30:',30h,'  46:',46h,'  5C:',5ch,'  72:',72h,'  88:',88h,'  9E:',9eh,'  B4:',0xb4,'  CA:',0xca,'  E0:',0xe0,'  F6:',0xf6,'     |'
db '|05:',05,'    1B:',1bh,'   31:',31h,'  47:',47h,'  5D:',5dh,'  73:',73h,'  89:',89h,'  9F:',9fh,'  B5:',0xb5,'  CB:',0xcb,'  E1:',0xe1,'  F7:',0xf7,'     |'
db '|06:',06,'    1C:',1ch,'   32:',32h,'  48:',48h,'  5E:',5eh,'  74:',74h,'  8A:',8ah,'  A0:',0xa0,'  B6:',0xb6,'  CC:',0xcc,'  E2:',0xe2,'  F8:',0xf8,'     |'
db '|07:beep 1D:',1dh,'   33:',33h,'  49:',49h,'  5F:',5fh,'  75:',75h,'  8B:',8bh,'  A1:',0xa1,'  B7:',0xb7,'  CD:',0xcd,'  E3:',0xe3,'  F9:',0xf9,'     |'
db '|08:back 1E:',1eh,'   34:',34h,'  4A:',4ah,'  60:',60h,'  76:',76h,'  8C:',8ch,'  A2:',0xa2,'  B8:',0xb8,'  CE:',0xce,'  E4:',0xe4,'  FA:',0xfa,'     |'
db '|09:tab  1F:',1fh,'   35:',35h,'  4B:',4bh,'  61:',61h,'  77:',77h,'  8D:',8dh,'  A3:',0xa3,'  B9:',0xb9,'  CF:',0xcf,'  E5:',0xe5,'  FB:',0xfb,'     |'
db '|0A:newl 20:spa 36:',36h,'  4C:',4ch,'  62:',62h,'  78:',78h,'  8E:',8eh,'  A4:',0xa4,'  BA:',0xba,'  D0:',0xd0,'  E6:',0xe6,'  FC:',0xfc,'     |'
db '|0B:',0Bh,'    21:',21h,'   37:',37h,'  4D:',4dh,'  63:',63h,'  79:',79h,'  8F:',8fh,'  A5:',0xa5,'  BB:',0xbb,'  D1:',0xd1,'  E7:',0xe7,'  FD:',0xfd,'     |'
db '|0C:',0Ch,'    22:',22h,'   38:',38h,'  4E:',4eh,'  64:',64h,'  7A:',7ah,'  90:',90h,'  A6:',0xa6,'  BC:',0xbc,'  D2:',0xd2,'  E8:',0xe8,'  FE:',0xfe,'     |'
db '|0D:cret 23:',23h,'   39:',39h,'  4F:',4fh,'  65:',65h,'  7B:',7bh,'  91:',91h,'  A7:',0xa7,'  BD:',0xbd,'  D3:',0xd3,'  E9:',0xe9,'  FF:res   |'
db '|0E:',0Eh,'    24:',24h,'   3A:',3ah,'  50:',50h,'  66:',66h,'  7C:',7ch,'  92:',92h,'  A8:',0xa8,'  BE:',0xbe,'  D4:',0xd4,'  EA:',0xea,'           |'
db '|0F:',0Fh,'    25:',25h,'   3B:',3bh,'  51:',51h,'  67:',67h,'  7D:',7dh,'  93:',93h,'  A9:',0xa9,'  BF:',0xbf,'  D5:',0xd5,'  EB:',0xeb,'   _       |'
db '|10:',10h,'    26:',26h,'   3C:',3ch,'  52:',52h,'  68:',68h,'  7E:',7eh,'  94:',94h,'  AA:',0xaa,'  C0:',0xc0,'  D6:',0xd6,'  EC:',0xec,'  -:ustz   |'
db '|11:',11h,'    27:',27h,'   3D:',3dh,'  53:',53h,'  69:',69h,'  7F:',7fh,'  95:',95h,'  AB:',0xab,'  C1:',0xc1,'  D7:',0xd7,'  ED:',0xed,'    ',01h,' ',02h,'    |'
db '|12:',12h,'    28:',28h,'   3E:',3eh,'  54:',54h,'  6A:',6ah,'  80:',80h,'  96:',96h,'  AC:',0xac,'  C2:',0xc2,'  D8:',0xd8,'  EE:',0xee,'           |'
db '|13:',13h,'    29:',29h,'   3F:',3fh,'  55:',55h,'  6B:',6bh,'  81:',81h,'  97:',97h,'  AD:',0xad,'  C3:',0xc3,'  D9:',0xd9,'  EF:',0xef,'    [^]/   |'
db '|14:',14h,'    2A:',2ah,'   40:',40h,'  56:',56h,'  6C:',6ch,'  82:',82h,'  98:',98h,'  AE:',0xae,'  C4:',0xc4,'  DA:',0xda,'  F0:',0xf0,'   {}-{}   |'
db '|15:',15h,'    2B:',2bh,'   41:',41h,'  57:',57h,'  6D:',6dh,'  83:',83h,'  99:',99h,'  AF:',0xaf,'  C5:',0xc5,'  DB:',0xdb,'  F1:',0xf1,'----------- ',0
;define ostring function
;outputs string in si
;string to be terminnated with a zero
ostring:
lodsb
cmp al,0        ;string terminator
je .end_ostring
mov ah,14
int 10h
jmp ostring
.end_ostring:
ret
;end of ostring function

;code segment****************************************************************************************

;define main function
;main code to be executed
main:
;output ASCII to hex chart
 mov si,a2hc
 call ostring
;return to kernel
 ret
;end of main function

;_____________________________________.
;__________________________________eof.