
/home/kushal/Documents/Codex/2026-11-08/i/outputs/bayer-gray/middle-ground/gcc16-unroll.o:     file format elf64-x86-64


Disassembly of section .text:

0000000000000000 <candidate_block>:
   0:	55                   	push   %rbp
   1:	48 8d 04 37          	lea    (%rdi,%rsi,1),%rax
   5:	49 89 d1             	mov    %rdx,%r9
   8:	48 89 fa             	mov    %rdi,%rdx
   b:	48 29 f2             	sub    %rsi,%rdx
   e:	c5 ed 76 d2          	vpcmpeqd %ymm2,%ymm2,%ymm2
  12:	48 01 c6             	add    %rax,%rsi
  15:	c5 f9 71 d2 08       	vpsrlw $0x8,%xmm2,%xmm0
  1a:	48 89 e5             	mov    %rsp,%rbp
  1d:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  21:	48 83 ec 48          	sub    $0x48,%rsp
  25:	c5 f9 db 58 01       	vpand  0x1(%rax),%xmm0,%xmm3
  2a:	c5 f9 db 7e 01       	vpand  0x1(%rsi),%xmm0,%xmm7
  2f:	c5 f9 db 0e          	vpand  (%rsi),%xmm0,%xmm1
  33:	c5 79 db 70 ff       	vpand  -0x1(%rax),%xmm0,%xmm14
  38:	c5 f9 db 20          	vpand  (%rax),%xmm0,%xmm4
  3c:	c5 79 db 67 01       	vpand  0x1(%rdi),%xmm0,%xmm12
  41:	c4 e2 7d 33 ff       	vpmovzxwd %xmm7,%ymm7
  46:	c5 f9 db 6f 02       	vpand  0x2(%rdi),%xmm0,%xmm5
  4b:	c5 79 db 4a 01       	vpand  0x1(%rdx),%xmm0,%xmm9
  50:	c4 e2 7d 33 c9       	vpmovzxwd %xmm1,%ymm1
  55:	c5 79 db 2f          	vpand  (%rdi),%xmm0,%xmm13
  59:	c5 79 db 50 02       	vpand  0x2(%rax),%xmm0,%xmm10
  5e:	c4 42 7d 33 f6       	vpmovzxwd %xmm14,%ymm14
  63:	c5 f9 db 77 ff       	vpand  -0x1(%rdi),%xmm0,%xmm6
  68:	c5 79 db 02          	vpand  (%rdx),%xmm0,%xmm8
  6c:	c4 e2 7d 33 ed       	vpmovzxwd %xmm5,%ymm5
  71:	c4 e2 7d 33 db       	vpmovzxwd %xmm3,%ymm3
  76:	c4 42 7d 33 c9       	vpmovzxwd %xmm9,%ymm9
  7b:	c4 42 7d 33 ed       	vpmovzxwd %xmm13,%ymm13
  80:	c4 42 7d 33 d2       	vpmovzxwd %xmm10,%ymm10
  85:	c4 e2 7d 33 f6       	vpmovzxwd %xmm6,%ymm6
  8a:	c4 42 7d 33 e4       	vpmovzxwd %xmm12,%ymm12
  8f:	c4 42 7d 33 c0       	vpmovzxwd %xmm8,%ymm8
  94:	c4 e2 7d 33 e4       	vpmovzxwd %xmm4,%ymm4
  99:	41 83 f8 01          	cmp    $0x1,%r8d
  9d:	0f 8e 35 03 00 00    	jle    3d8 <candidate_block+0x3d8>
  a3:	c5 79 db 7a 02       	vpand  0x2(%rdx),%xmm0,%xmm15
  a8:	c5 2d fe d4          	vpaddd %ymm4,%ymm10,%ymm10
  ac:	c5 3d fe dc          	vpaddd %ymm4,%ymm8,%ymm11
  b0:	c4 41 2d fe c0       	vpaddd %ymm8,%ymm10,%ymm8
  b5:	c5 f9 db 46 ff       	vpand  -0x1(%rsi),%xmm0,%xmm0
  ba:	c4 c1 4d fe f4       	vpaddd %ymm12,%ymm6,%ymm6
  bf:	c4 42 7d 33 ff       	vpmovzxwd %xmm15,%ymm15
  c4:	c5 d5 fe eb          	vpaddd %ymm3,%ymm5,%ymm5
  c8:	c4 41 35 fe cd       	vpaddd %ymm13,%ymm9,%ymm9
  cd:	c4 41 3d fe c7       	vpaddd %ymm15,%ymm8,%ymm8
  d2:	c4 c1 75 fe ce       	vpaddd %ymm14,%ymm1,%ymm1
  d7:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
  dc:	c4 c1 3d 72 d0 02    	vpsrld $0x2,%ymm8,%ymm8
  e2:	c4 c1 25 72 d3 01    	vpsrld $0x1,%ymm11,%ymm11
  e8:	c4 c1 55 fe e9       	vpaddd %ymm9,%ymm5,%ymm5
  ed:	c5 7d 7f 44 24 e8    	vmovdqa %ymm8,-0x18(%rsp)
  f3:	c4 41 65 fe c5       	vpaddd %ymm13,%ymm3,%ymm8
  f8:	c5 d5 72 d5 02       	vpsrld $0x2,%ymm5,%ymm5
  fd:	c4 c1 75 fe c8       	vpaddd %ymm8,%ymm1,%ymm1
 102:	c5 4d fe c7          	vpaddd %ymm7,%ymm6,%ymm8
 106:	c5 fd 7f 6c 24 c8    	vmovdqa %ymm5,-0x38(%rsp)
 10c:	c4 c1 55 72 d2 01    	vpsrld $0x1,%ymm10,%ymm5
 112:	c4 c1 45 fe fc       	vpaddd %ymm12,%ymm7,%ymm7
 117:	c5 bd fe c0          	vpaddd %ymm0,%ymm8,%ymm0
 11b:	c5 fd 7f 6c 24 88    	vmovdqa %ymm5,-0x78(%rsp)
 121:	c5 85 72 d6 01       	vpsrld $0x1,%ymm6,%ymm15
 126:	c5 c5 72 d7 01       	vpsrld $0x1,%ymm7,%ymm7
 12b:	c5 fd 72 d0 02       	vpsrld $0x2,%ymm0,%ymm0
 130:	c5 fd 7f 7c 24 28    	vmovdqa %ymm7,0x28(%rsp)
 136:	c5 c5 72 d1 02       	vpsrld $0x2,%ymm1,%ymm7
 13b:	c5 fd 7f 44 24 08    	vmovdqa %ymm0,0x8(%rsp)
 141:	c5 fd 7f 7c 24 a8    	vmovdqa %ymm7,-0x58(%rsp)
 147:	45 85 c0             	test   %r8d,%r8d
 14a:	c5 7d 7f d8          	vmovdqa %ymm11,%ymm0
 14e:	0f 94 c0             	sete   %al
 151:	41 83 f8 03          	cmp    $0x3,%r8d
 155:	0f 94 c2             	sete   %dl
 158:	08 d0                	or     %dl,%al
 15a:	74 09                	je     165 <candidate_block+0x165>
 15c:	c5 7d 7f f8          	vmovdqa %ymm15,%ymm0
 160:	c4 41 7d 6f fb       	vmovdqa %ymm11,%ymm15
 165:	ba 40 00 00 00       	mov    $0x40,%edx
 16a:	c5 f1 ef c9          	vpxor  %xmm1,%xmm1,%xmm1
 16e:	c5 f9 6e ea          	vmovd  %edx,%xmm5
 172:	ba 00 9f ab fd       	mov    $0xfdab9f00,%edx
 177:	c5 f9 6e f2          	vmovd  %edx,%xmm6
 17b:	ba 86 4a 00 00       	mov    $0x4a86,%edx
 180:	c4 e2 7d 58 ed       	vpbroadcastd %xmm5,%ymm5
 185:	c5 f9 6e fa          	vmovd  %edx,%xmm7
 189:	ba 00 01 08 00       	mov    $0x80100,%edx
 18e:	c4 e2 7d 58 f6       	vpbroadcastd %xmm6,%ymm6
 193:	c5 79 6e c2          	vmovd  %edx,%xmm8
 197:	ba 87 40 00 00       	mov    $0x4087,%edx
 19c:	c4 e2 7d 58 ff       	vpbroadcastd %xmm7,%ymm7
 1a1:	c5 79 6e ca          	vmovd  %edx,%xmm9
 1a5:	ba de 20 00 00       	mov    $0x20de,%edx
 1aa:	c4 42 7d 58 c0       	vpbroadcastd %xmm8,%ymm8
 1af:	c5 79 6e d2          	vmovd  %edx,%xmm10
 1b3:	ba 88 0c 00 00       	mov    $0xc88,%edx
 1b8:	c4 42 7d 58 c9       	vpbroadcastd %xmm9,%ymm9
 1bd:	c5 79 6e da          	vmovd  %edx,%xmm11
 1c1:	c4 42 15 40 e9       	vpmulld %ymm9,%ymm13,%ymm13
 1c6:	c4 42 7d 58 d2       	vpbroadcastd %xmm10,%ymm10
 1cb:	c4 42 7d 58 db       	vpbroadcastd %xmm11,%ymm11
 1d0:	c4 c2 7d 40 c2       	vpmulld %ymm10,%ymm0,%ymm0
 1d5:	c4 42 05 40 f3       	vpmulld %ymm11,%ymm15,%ymm14
 1da:	c5 7d 6f 7c 24 e8    	vmovdqa -0x18(%rsp),%ymm15
 1e0:	c4 41 15 fe e8       	vpaddd %ymm8,%ymm13,%ymm13
 1e5:	c5 8d fe c0          	vpaddd %ymm0,%ymm14,%ymm0
 1e9:	c5 8d 72 d2 11       	vpsrld $0x11,%ymm2,%ymm14
 1ee:	c4 c1 7d fe c5       	vpaddd %ymm13,%ymm0,%ymm0
 1f3:	c5 95 72 d2 18       	vpsrld $0x18,%ymm2,%ymm13
 1f8:	c5 fd 72 d0 09       	vpsrld $0x9,%ymm0,%ymm0
 1fd:	c5 fd fe c0          	vpaddd %ymm0,%ymm0,%ymm0
 201:	c4 42 7d 39 f6       	vpminsd %ymm14,%ymm0,%ymm14
 206:	c4 e2 0d 40 c7       	vpmulld %ymm7,%ymm14,%ymm0
 20b:	c5 fd fe c6          	vpaddd %ymm6,%ymm0,%ymm0
 20f:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 214:	c5 fd fe c5          	vpaddd %ymm5,%ymm0,%ymm0
 218:	c5 8d 72 e0 07       	vpsrad $0x7,%ymm0,%ymm14
 21d:	c4 c2 0d 39 c5       	vpminsd %ymm13,%ymm14,%ymm0
 222:	c4 62 75 3d e8       	vpmaxsd %ymm0,%ymm1,%ymm13
 227:	c5 7d 7f f8          	vmovdqa %ymm15,%ymm0
 22b:	84 c0                	test   %al,%al
 22d:	74 09                	je     238 <candidate_block+0x238>
 22f:	c5 7d 7f e0          	vmovdqa %ymm12,%ymm0
 233:	c4 41 7d 6f e7       	vmovdqa %ymm15,%ymm12
 238:	c4 42 1d 40 e3       	vpmulld %ymm11,%ymm12,%ymm12
 23d:	c4 c2 7d 40 c2       	vpmulld %ymm10,%ymm0,%ymm0
 242:	c5 7d 6f 7c 24 08    	vmovdqa 0x8(%rsp),%ymm15
 248:	c5 8d 72 d2 11       	vpsrld $0x11,%ymm2,%ymm14
 24d:	c5 9d fe c0          	vpaddd %ymm0,%ymm12,%ymm0
 251:	c4 62 35 40 64 24 c8 	vpmulld -0x38(%rsp),%ymm9,%ymm12
 258:	c4 41 1d fe e0       	vpaddd %ymm8,%ymm12,%ymm12
 25d:	c4 c1 7d fe c4       	vpaddd %ymm12,%ymm0,%ymm0
 262:	c5 9d 72 d2 18       	vpsrld $0x18,%ymm2,%ymm12
 267:	c5 fd 72 d0 09       	vpsrld $0x9,%ymm0,%ymm0
 26c:	c5 fd fe c0          	vpaddd %ymm0,%ymm0,%ymm0
 270:	c4 42 7d 39 f6       	vpminsd %ymm14,%ymm0,%ymm14
 275:	c4 e2 0d 40 c7       	vpmulld %ymm7,%ymm14,%ymm0
 27a:	c5 fd fe c6          	vpaddd %ymm6,%ymm0,%ymm0
 27e:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 283:	c5 fd fe c5          	vpaddd %ymm5,%ymm0,%ymm0
 287:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 28c:	c4 42 7d 39 e4       	vpminsd %ymm12,%ymm0,%ymm12
 291:	c4 c2 75 3d c4       	vpmaxsd %ymm12,%ymm1,%ymm0
 296:	c4 43 7d 39 ec 01    	vextracti128 $0x1,%ymm13,%xmm12
 29c:	c4 42 11 2b ec       	vpackusdw %xmm12,%xmm13,%xmm13
 2a1:	c4 c3 7d 39 c4 01    	vextracti128 $0x1,%ymm0,%xmm12
 2a7:	c4 c2 79 2b c4       	vpackusdw %xmm12,%xmm0,%xmm0
 2ac:	c5 91 67 c0          	vpackuswb %xmm0,%xmm13,%xmm0
 2b0:	c5 99 73 d8 08       	vpsrldq $0x8,%xmm0,%xmm12
 2b5:	c4 c1 79 60 c4       	vpunpcklbw %xmm12,%xmm0,%xmm0
 2ba:	c4 c1 7a 7f 01       	vmovdqu %xmm0,(%r9)
 2bf:	c5 7d 7f f8          	vmovdqa %ymm15,%ymm0
 2c3:	84 c0                	test   %al,%al
 2c5:	74 08                	je     2cf <candidate_block+0x2cf>
 2c7:	c5 fd 6f c4          	vmovdqa %ymm4,%ymm0
 2cb:	c5 7d 7f fc          	vmovdqa %ymm15,%ymm4
 2cf:	c4 c2 5d 40 e2       	vpmulld %ymm10,%ymm4,%ymm4
 2d4:	c4 c2 7d 40 c3       	vpmulld %ymm11,%ymm0,%ymm0
 2d9:	c5 9d 72 d2 11       	vpsrld $0x11,%ymm2,%ymm12
 2de:	c5 fd fe c4          	vpaddd %ymm4,%ymm0,%ymm0
 2e2:	c4 e2 35 40 64 24 a8 	vpmulld -0x58(%rsp),%ymm9,%ymm4
 2e9:	c4 c1 5d fe e0       	vpaddd %ymm8,%ymm4,%ymm4
 2ee:	c5 fd fe c4          	vpaddd %ymm4,%ymm0,%ymm0
 2f2:	c5 dd 72 d2 18       	vpsrld $0x18,%ymm2,%ymm4
 2f7:	c5 fd 72 d0 09       	vpsrld $0x9,%ymm0,%ymm0
 2fc:	c5 fd fe c0          	vpaddd %ymm0,%ymm0,%ymm0
 300:	c4 c2 7d 39 c4       	vpminsd %ymm12,%ymm0,%ymm0
 305:	c4 e2 7d 40 c7       	vpmulld %ymm7,%ymm0,%ymm0
 30a:	c5 fd fe c6          	vpaddd %ymm6,%ymm0,%ymm0
 30e:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 313:	c5 fd fe c5          	vpaddd %ymm5,%ymm0,%ymm0
 317:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 31c:	c4 e2 7d 39 c4       	vpminsd %ymm4,%ymm0,%ymm0
 321:	c4 e2 75 3d e0       	vpmaxsd %ymm0,%ymm1,%ymm4
 326:	84 c0                	test   %al,%al
 328:	0f 84 92 00 00 00    	je     3c0 <candidate_block+0x3c0>
 32e:	c5 7d 6f 64 24 28    	vmovdqa 0x28(%rsp),%ymm12
 334:	c5 fd 6f 44 24 88    	vmovdqa -0x78(%rsp),%ymm0
 33a:	c4 c2 7d 40 c3       	vpmulld %ymm11,%ymm0,%ymm0
 33f:	c4 42 1d 40 e2       	vpmulld %ymm10,%ymm12,%ymm12
 344:	c4 c2 65 40 d9       	vpmulld %ymm9,%ymm3,%ymm3
 349:	c4 c1 7d fe c4       	vpaddd %ymm12,%ymm0,%ymm0
 34e:	c4 c1 65 fe d8       	vpaddd %ymm8,%ymm3,%ymm3
 353:	c5 fd fe c3          	vpaddd %ymm3,%ymm0,%ymm0
 357:	c5 e5 72 d2 11       	vpsrld $0x11,%ymm2,%ymm3
 35c:	c5 fd 72 d0 09       	vpsrld $0x9,%ymm0,%ymm0
 361:	c5 ed 72 d2 18       	vpsrld $0x18,%ymm2,%ymm2
 366:	c5 fd fe c0          	vpaddd %ymm0,%ymm0,%ymm0
 36a:	c4 e2 7d 39 c3       	vpminsd %ymm3,%ymm0,%ymm0
 36f:	c4 e2 7d 40 c7       	vpmulld %ymm7,%ymm0,%ymm0
 374:	c5 fd fe c6          	vpaddd %ymm6,%ymm0,%ymm0
 378:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 37d:	c5 fd fe c5          	vpaddd %ymm5,%ymm0,%ymm0
 381:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 386:	c4 e2 7d 39 c2       	vpminsd %ymm2,%ymm0,%ymm0
 38b:	c4 e2 75 3d c8       	vpmaxsd %ymm0,%ymm1,%ymm1
 390:	c4 e3 7d 39 e0 01    	vextracti128 $0x1,%ymm4,%xmm0
 396:	c4 e2 59 2b e0       	vpackusdw %xmm0,%xmm4,%xmm4
 39b:	c4 e3 7d 39 c8 01    	vextracti128 $0x1,%ymm1,%xmm0
 3a1:	c4 e2 71 2b c8       	vpackusdw %xmm0,%xmm1,%xmm1
 3a6:	c5 d9 67 e1          	vpackuswb %xmm1,%xmm4,%xmm4
 3aa:	c5 f9 73 dc 08       	vpsrldq $0x8,%xmm4,%xmm0
 3af:	c5 d9 60 e0          	vpunpcklbw %xmm0,%xmm4,%xmm4
 3b3:	c4 c1 7a 7f 24 09    	vmovdqu %xmm4,(%r9,%rcx,1)
 3b9:	c5 f8 77             	vzeroupper
 3bc:	c9                   	leave
 3bd:	c3                   	ret
 3be:	66 90                	xchg   %ax,%ax
 3c0:	c5 fd 6f 44 24 28    	vmovdqa 0x28(%rsp),%ymm0
 3c6:	c5 7d 6f 64 24 88    	vmovdqa -0x78(%rsp),%ymm12
 3cc:	e9 69 ff ff ff       	jmp    33a <candidate_block+0x33a>
 3d1:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
 3d8:	c5 79 db 7a ff       	vpand  -0x1(%rdx),%xmm0,%xmm15
 3dd:	c5 f9 db 46 02       	vpand  0x2(%rsi),%xmm0,%xmm0
 3e2:	c5 0d fe f3          	vpaddd %ymm3,%ymm14,%ymm14
 3e6:	c5 fd 7f 5c 24 88    	vmovdqa %ymm3,-0x78(%rsp)
 3ec:	c4 c1 55 fe ed       	vpaddd %ymm13,%ymm5,%ymm5
 3f1:	c4 41 0d fe d9       	vpaddd %ymm9,%ymm14,%ymm11
 3f6:	c5 fd 7f 64 24 a8    	vmovdqa %ymm4,-0x58(%rsp)
 3fc:	c4 42 7d 33 ff       	vpmovzxwd %xmm15,%ymm15
 401:	c4 c1 4d fe f0       	vpaddd %ymm8,%ymm6,%ymm6
 406:	c4 41 65 fe c9       	vpaddd %ymm9,%ymm3,%ymm9
 40b:	c5 7d 7f 64 24 c8    	vmovdqa %ymm12,-0x38(%rsp)
 411:	c4 41 75 fe c5       	vpaddd %ymm13,%ymm1,%ymm8
 416:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
 41b:	c5 d5 fe c9          	vpaddd %ymm1,%ymm5,%ymm1
 41f:	c4 41 25 fe df       	vpaddd %ymm15,%ymm11,%ymm11
 424:	c4 c1 35 72 d1 01    	vpsrld $0x1,%ymm9,%ymm9
 42a:	c5 1d fe fc          	vpaddd %ymm4,%ymm12,%ymm15
 42e:	c4 c1 45 fe fa       	vpaddd %ymm10,%ymm7,%ymm7
 433:	c5 f5 fe c8          	vpaddd %ymm0,%ymm1,%ymm1
 437:	c4 c1 25 72 d3 02    	vpsrld $0x2,%ymm11,%ymm11
 43d:	c5 7d 7f 4c 24 e8    	vmovdqa %ymm9,-0x18(%rsp)
 443:	c4 c1 4d fe f7       	vpaddd %ymm15,%ymm6,%ymm6
 448:	c4 c1 45 fe ff       	vpaddd %ymm15,%ymm7,%ymm7
 44d:	c4 c1 35 72 d0 01    	vpsrld $0x1,%ymm8,%ymm9
 453:	c5 f5 72 d1 02       	vpsrld $0x2,%ymm1,%ymm1
 458:	c4 41 7d 6f fd       	vmovdqa %ymm13,%ymm15
 45d:	c5 7d 7f 4c 24 08    	vmovdqa %ymm9,0x8(%rsp)
 463:	c5 fd 7f 4c 24 28    	vmovdqa %ymm1,0x28(%rsp)
 469:	c5 e5 72 d7 02       	vpsrld $0x2,%ymm7,%ymm3
 46e:	c4 c1 5d 72 d6 01    	vpsrld $0x1,%ymm14,%ymm4
 474:	c5 9d 72 d5 01       	vpsrld $0x1,%ymm5,%ymm12
 479:	c5 95 72 d6 02       	vpsrld $0x2,%ymm6,%ymm13
 47e:	e9 c4 fc ff ff       	jmp    147 <candidate_block+0x147>
