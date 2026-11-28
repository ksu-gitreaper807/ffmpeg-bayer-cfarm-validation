
/home/kushal/Documents/Codex/2026-11-08/i/outputs/bayer-gray/middle-ground/gcc16-weights.o:     file format elf64-x86-64


Disassembly of section .text:

0000000000000000 <candidate_block>:
   0:	55                   	push   %rbp
   1:	49 89 d1             	mov    %rdx,%r9
   4:	48 8d 04 37          	lea    (%rdi,%rsi,1),%rax
   8:	48 89 fa             	mov    %rdi,%rdx
   b:	48 29 f2             	sub    %rsi,%rdx
   e:	49 89 cb             	mov    %rcx,%r11
  11:	48 01 c6             	add    %rax,%rsi
  14:	48 89 e5             	mov    %rsp,%rbp
  17:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  1b:	48 83 ec 08          	sub    $0x8,%rsp
  1f:	45 85 c0             	test   %r8d,%r8d
  22:	0f 84 30 03 00 00    	je     358 <candidate_block+0x358>
  28:	b9 de 20 00 00       	mov    $0x20de,%ecx
  2d:	41 ba 88 0c 00 00    	mov    $0xc88,%r10d
  33:	41 83 f8 03          	cmp    $0x3,%r8d
  37:	0f 84 1b 03 00 00    	je     358 <candidate_block+0x358>
  3d:	c5 d5 76 ed          	vpcmpeqd %ymm5,%ymm5,%ymm5
  41:	c5 e1 71 d5 08       	vpsrlw $0x8,%xmm5,%xmm3
  46:	c5 e1 db 50 01       	vpand  0x1(%rax),%xmm3,%xmm2
  4b:	c5 61 db 5e 01       	vpand  0x1(%rsi),%xmm3,%xmm11
  50:	c5 61 db 06          	vpand  (%rsi),%xmm3,%xmm8
  54:	c5 61 db 68 ff       	vpand  -0x1(%rax),%xmm3,%xmm13
  59:	c5 e1 db 30          	vpand  (%rax),%xmm3,%xmm6
  5d:	c5 e1 db 7f 01       	vpand  0x1(%rdi),%xmm3,%xmm7
  62:	c4 42 7d 33 db       	vpmovzxwd %xmm11,%ymm11
  67:	c5 e1 db 47 02       	vpand  0x2(%rdi),%xmm3,%xmm0
  6c:	c5 61 db 62 01       	vpand  0x1(%rdx),%xmm3,%xmm12
  71:	c4 42 7d 33 c0       	vpmovzxwd %xmm8,%ymm8
  76:	c5 e1 db 0f          	vpand  (%rdi),%xmm3,%xmm1
  7a:	c5 61 db 48 02       	vpand  0x2(%rax),%xmm3,%xmm9
  7f:	c4 42 7d 33 ed       	vpmovzxwd %xmm13,%ymm13
  84:	c5 61 db 57 ff       	vpand  -0x1(%rdi),%xmm3,%xmm10
  89:	c5 e1 db 22          	vpand  (%rdx),%xmm3,%xmm4
  8d:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
  92:	c4 e2 7d 33 d2       	vpmovzxwd %xmm2,%ymm2
  97:	c4 42 7d 33 e4       	vpmovzxwd %xmm12,%ymm12
  9c:	c4 e2 7d 33 c9       	vpmovzxwd %xmm1,%ymm1
  a1:	c4 42 7d 33 c9       	vpmovzxwd %xmm9,%ymm9
  a6:	c4 42 7d 33 d2       	vpmovzxwd %xmm10,%ymm10
  ab:	c4 e2 7d 33 ff       	vpmovzxwd %xmm7,%ymm7
  b0:	c4 e2 7d 33 e4       	vpmovzxwd %xmm4,%ymm4
  b5:	c4 62 7d 33 fe       	vpmovzxwd %xmm6,%ymm15
  ba:	41 83 f8 01          	cmp    $0x1,%r8d
  be:	0f 8e ac 02 00 00    	jle    370 <candidate_block+0x370>
  c4:	c5 61 db 72 02       	vpand  0x2(%rdx),%xmm3,%xmm14
  c9:	c5 1d fe e1          	vpaddd %ymm1,%ymm12,%ymm12
  cd:	c5 e1 db 5e ff       	vpand  -0x1(%rsi),%xmm3,%xmm3
  d2:	c5 fd fe c2          	vpaddd %ymm2,%ymm0,%ymm0
  d6:	c5 2d fe d7          	vpaddd %ymm7,%ymm10,%ymm10
  da:	c4 c1 7d fe c4       	vpaddd %ymm12,%ymm0,%ymm0
  df:	c4 41 3d fe c5       	vpaddd %ymm13,%ymm8,%ymm8
  e4:	c4 e2 7d 33 db       	vpmovzxwd %xmm3,%ymm3
  e9:	c5 6d fe e1          	vpaddd %ymm1,%ymm2,%ymm12
  ed:	c4 41 35 fe cf       	vpaddd %ymm15,%ymm9,%ymm9
  f2:	c4 42 7d 33 f6       	vpmovzxwd %xmm14,%ymm14
  f7:	c4 41 3d fe c4       	vpaddd %ymm12,%ymm8,%ymm8
  fc:	c4 41 2d fe e3       	vpaddd %ymm11,%ymm10,%ymm12
 101:	c5 fd 72 d0 02       	vpsrld $0x2,%ymm0,%ymm0
 106:	c5 9d fe db          	vpaddd %ymm3,%ymm12,%ymm3
 10a:	c4 c1 5d fe f7       	vpaddd %ymm15,%ymm4,%ymm6
 10f:	c4 c1 15 72 d0 02    	vpsrld $0x2,%ymm8,%ymm13
 115:	c5 e5 72 d3 02       	vpsrld $0x2,%ymm3,%ymm3
 11a:	c5 b5 fe e4          	vpaddd %ymm4,%ymm9,%ymm4
 11e:	c5 25 fe df          	vpaddd %ymm7,%ymm11,%ymm11
 122:	c5 7d 7f 6c 24 a8    	vmovdqa %ymm13,-0x58(%rsp)
 128:	c4 c1 5d fe e6       	vpaddd %ymm14,%ymm4,%ymm4
 12d:	c5 fd 7f 5c 24 c8    	vmovdqa %ymm3,-0x38(%rsp)
 133:	c4 c1 0d 72 d1 01    	vpsrld $0x1,%ymm9,%ymm14
 139:	c4 c1 65 72 d3 01    	vpsrld $0x1,%ymm11,%ymm3
 13f:	c5 cd 72 d6 01       	vpsrld $0x1,%ymm6,%ymm6
 144:	c5 7d 7f 74 24 88    	vmovdqa %ymm14,-0x78(%rsp)
 14a:	c5 fd 7f 5c 24 e8    	vmovdqa %ymm3,-0x18(%rsp)
 150:	c5 dd 72 d4 02       	vpsrld $0x2,%ymm4,%ymm4
 155:	c4 c1 65 72 d2 01    	vpsrld $0x1,%ymm10,%ymm3
 15b:	b8 87 40 00 00       	mov    $0x4087,%eax
 160:	c4 41 79 6e ca       	vmovd  %r10d,%xmm9
 165:	c5 79 6e c1          	vmovd  %ecx,%xmm8
 169:	c5 79 6e d8          	vmovd  %eax,%xmm11
 16d:	c4 42 7d 58 c9       	vpbroadcastd %xmm9,%ymm9
 172:	c4 42 7d 58 c0       	vpbroadcastd %xmm8,%ymm8
 177:	b8 00 01 08 00       	mov    $0x80100,%eax
 17c:	c4 42 7d 58 db       	vpbroadcastd %xmm11,%ymm11
 181:	c4 e2 35 40 db       	vpmulld %ymm3,%ymm9,%ymm3
 186:	c5 79 6e e8          	vmovd  %eax,%xmm13
 18a:	b8 86 4a 00 00       	mov    $0x4a86,%eax
 18f:	c4 c2 75 40 cb       	vpmulld %ymm11,%ymm1,%ymm1
 194:	c4 e2 3d 40 f6       	vpmulld %ymm6,%ymm8,%ymm6
 199:	c4 42 7d 58 ed       	vpbroadcastd %xmm13,%ymm13
 19e:	c4 e2 35 40 ff       	vpmulld %ymm7,%ymm9,%ymm7
 1a3:	c4 c2 7d 40 c3       	vpmulld %ymm11,%ymm0,%ymm0
 1a8:	c5 79 6e e0          	vmovd  %eax,%xmm12
 1ac:	b8 00 9f ab fd       	mov    $0xfdab9f00,%eax
 1b1:	c4 e2 3d 40 e4       	vpmulld %ymm4,%ymm8,%ymm4
 1b6:	c5 8d 72 d5 11       	vpsrld $0x11,%ymm5,%ymm14
 1bb:	c4 42 7d 58 e4       	vpbroadcastd %xmm12,%ymm12
 1c0:	c5 79 6e d0          	vmovd  %eax,%xmm10
 1c4:	c5 d5 72 d5 18       	vpsrld $0x18,%ymm5,%ymm5
 1c9:	b8 40 00 00 00       	mov    $0x40,%eax
 1ce:	c4 42 7d 58 d2       	vpbroadcastd %xmm10,%ymm10
 1d3:	c4 c1 4d fe f5       	vpaddd %ymm13,%ymm6,%ymm6
 1d8:	c5 e5 fe c9          	vpaddd %ymm1,%ymm3,%ymm1
 1dc:	c5 e1 ef db          	vpxor  %xmm3,%xmm3,%xmm3
 1e0:	c5 f5 fe ce          	vpaddd %ymm6,%ymm1,%ymm1
 1e4:	c5 c5 fe c0          	vpaddd %ymm0,%ymm7,%ymm0
 1e8:	c5 f9 6e f0          	vmovd  %eax,%xmm6
 1ec:	c4 c1 5d fe e5       	vpaddd %ymm13,%ymm4,%ymm4
 1f1:	c5 f5 72 d1 09       	vpsrld $0x9,%ymm1,%ymm1
 1f6:	c4 e2 7d 58 f6       	vpbroadcastd %xmm6,%ymm6
 1fb:	c5 fd fe c4          	vpaddd %ymm4,%ymm0,%ymm0
 1ff:	c5 f5 fe c9          	vpaddd %ymm1,%ymm1,%ymm1
 203:	c5 fd 72 d0 09       	vpsrld $0x9,%ymm0,%ymm0
 208:	c4 c2 75 39 ce       	vpminsd %ymm14,%ymm1,%ymm1
 20d:	c5 fd fe c0          	vpaddd %ymm0,%ymm0,%ymm0
 211:	c4 c2 75 40 cc       	vpmulld %ymm12,%ymm1,%ymm1
 216:	c4 c2 7d 39 c6       	vpminsd %ymm14,%ymm0,%ymm0
 21b:	c4 c2 7d 40 c4       	vpmulld %ymm12,%ymm0,%ymm0
 220:	c4 c1 75 fe ca       	vpaddd %ymm10,%ymm1,%ymm1
 225:	c5 f5 72 e1 0e       	vpsrad $0xe,%ymm1,%ymm1
 22a:	c4 c1 7d fe c2       	vpaddd %ymm10,%ymm0,%ymm0
 22f:	c5 f5 fe ce          	vpaddd %ymm6,%ymm1,%ymm1
 233:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 238:	c5 f5 72 e1 07       	vpsrad $0x7,%ymm1,%ymm1
 23d:	c5 fd fe c6          	vpaddd %ymm6,%ymm0,%ymm0
 241:	c4 e2 75 39 cd       	vpminsd %ymm5,%ymm1,%ymm1
 246:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 24b:	c4 e2 65 3d c9       	vpmaxsd %ymm1,%ymm3,%ymm1
 250:	c4 e2 7d 39 c5       	vpminsd %ymm5,%ymm0,%ymm0
 255:	c4 e3 7d 39 cc 01    	vextracti128 $0x1,%ymm1,%xmm4
 25b:	c4 e2 65 3d c0       	vpmaxsd %ymm0,%ymm3,%ymm0
 260:	c4 e2 71 2b cc       	vpackusdw %xmm4,%xmm1,%xmm1
 265:	c4 e3 7d 39 c4 01    	vextracti128 $0x1,%ymm0,%xmm4
 26b:	c4 e2 79 2b c4       	vpackusdw %xmm4,%xmm0,%xmm0
 270:	c5 f1 67 c0          	vpackuswb %xmm0,%xmm1,%xmm0
 274:	c5 f1 73 d8 08       	vpsrldq $0x8,%xmm0,%xmm1
 279:	c5 f9 60 c1          	vpunpcklbw %xmm1,%xmm0,%xmm0
 27d:	c4 e2 25 40 4c 24 a8 	vpmulld -0x58(%rsp),%ymm11,%ymm1
 284:	c4 c1 7a 7f 01       	vmovdqu %xmm0,(%r9)
 289:	c4 c2 3d 40 c7       	vpmulld %ymm15,%ymm8,%ymm0
 28e:	c4 62 3d 40 44 24 88 	vpmulld -0x78(%rsp),%ymm8,%ymm8
 295:	c5 f5 fe c0          	vpaddd %ymm0,%ymm1,%ymm0
 299:	c4 e2 35 40 4c 24 c8 	vpmulld -0x38(%rsp),%ymm9,%ymm1
 2a0:	c4 c1 75 fe cd       	vpaddd %ymm13,%ymm1,%ymm1
 2a5:	c5 fd fe c1          	vpaddd %ymm1,%ymm0,%ymm0
 2a9:	c4 c2 6d 40 cb       	vpmulld %ymm11,%ymm2,%ymm1
 2ae:	c4 e2 35 40 54 24 e8 	vpmulld -0x18(%rsp),%ymm9,%ymm2
 2b5:	c4 c1 6d fe d5       	vpaddd %ymm13,%ymm2,%ymm2
 2ba:	c5 fd 72 d0 09       	vpsrld $0x9,%ymm0,%ymm0
 2bf:	c5 fd fe c0          	vpaddd %ymm0,%ymm0,%ymm0
 2c3:	c4 c2 7d 39 c6       	vpminsd %ymm14,%ymm0,%ymm0
 2c8:	c4 c2 7d 40 c4       	vpmulld %ymm12,%ymm0,%ymm0
 2cd:	c4 c1 75 fe c8       	vpaddd %ymm8,%ymm1,%ymm1
 2d2:	c5 f5 fe ca          	vpaddd %ymm2,%ymm1,%ymm1
 2d6:	c5 f5 72 d1 09       	vpsrld $0x9,%ymm1,%ymm1
 2db:	c5 f5 fe c9          	vpaddd %ymm1,%ymm1,%ymm1
 2df:	c4 c2 75 39 ce       	vpminsd %ymm14,%ymm1,%ymm1
 2e4:	c4 c1 7d fe c2       	vpaddd %ymm10,%ymm0,%ymm0
 2e9:	c4 c2 75 40 cc       	vpmulld %ymm12,%ymm1,%ymm1
 2ee:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 2f3:	c5 fd fe c6          	vpaddd %ymm6,%ymm0,%ymm0
 2f7:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 2fc:	c4 e2 7d 39 c5       	vpminsd %ymm5,%ymm0,%ymm0
 301:	c4 e2 65 3d c0       	vpmaxsd %ymm0,%ymm3,%ymm0
 306:	c4 c1 75 fe ca       	vpaddd %ymm10,%ymm1,%ymm1
 30b:	c5 f5 72 e1 0e       	vpsrad $0xe,%ymm1,%ymm1
 310:	c5 f5 fe ce          	vpaddd %ymm6,%ymm1,%ymm1
 314:	c5 f5 72 e1 07       	vpsrad $0x7,%ymm1,%ymm1
 319:	c4 e2 75 39 cd       	vpminsd %ymm5,%ymm1,%ymm1
 31e:	c4 e2 65 3d d9       	vpmaxsd %ymm1,%ymm3,%ymm3
 323:	c4 e3 7d 39 c1 01    	vextracti128 $0x1,%ymm0,%xmm1
 329:	c4 e2 79 2b c1       	vpackusdw %xmm1,%xmm0,%xmm0
 32e:	c4 e3 7d 39 d9 01    	vextracti128 $0x1,%ymm3,%xmm1
 334:	c4 e2 61 2b d9       	vpackusdw %xmm1,%xmm3,%xmm3
 339:	c5 f9 67 c3          	vpackuswb %xmm3,%xmm0,%xmm0
 33d:	c5 f1 73 d8 08       	vpsrldq $0x8,%xmm0,%xmm1
 342:	c5 f9 60 c1          	vpunpcklbw %xmm1,%xmm0,%xmm0
 346:	c4 81 7a 7f 04 19    	vmovdqu %xmm0,(%r9,%r11,1)
 34c:	c5 f8 77             	vzeroupper
 34f:	c9                   	leave
 350:	c3                   	ret
 351:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
 358:	b9 88 0c 00 00       	mov    $0xc88,%ecx
 35d:	41 ba de 20 00 00    	mov    $0x20de,%r10d
 363:	e9 d5 fc ff ff       	jmp    3d <candidate_block+0x3d>
 368:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
 36f:	00 
 370:	c5 15 fe ea          	vpaddd %ymm2,%ymm13,%ymm13
 374:	c5 61 db 72 ff       	vpand  -0x1(%rdx),%xmm3,%xmm14
 379:	c5 e1 db 5e 02       	vpand  0x2(%rsi),%xmm3,%xmm3
 37e:	c5 fd 7f 54 24 88    	vmovdqa %ymm2,-0x78(%rsp)
 384:	c4 c1 15 fe f4       	vpaddd %ymm12,%ymm13,%ymm6
 389:	c5 2d fe d4          	vpaddd %ymm4,%ymm10,%ymm10
 38d:	c5 7d 7f 7c 24 a8    	vmovdqa %ymm15,-0x58(%rsp)
 393:	c4 c1 6d fe e4       	vpaddd %ymm12,%ymm2,%ymm4
 398:	c5 7d fe e1          	vpaddd %ymm1,%ymm0,%ymm12
 39c:	c4 42 7d 33 f6       	vpmovzxwd %xmm14,%ymm14
 3a1:	c5 bd fe c1          	vpaddd %ymm1,%ymm8,%ymm0
 3a5:	c4 e2 7d 33 db       	vpmovzxwd %xmm3,%ymm3
 3aa:	c4 41 1d fe c0       	vpaddd %ymm8,%ymm12,%ymm8
 3af:	c4 c1 4d fe f6       	vpaddd %ymm14,%ymm6,%ymm6
 3b4:	c4 41 25 fe c9       	vpaddd %ymm9,%ymm11,%ymm9
 3b9:	c5 fd 72 d0 01       	vpsrld $0x1,%ymm0,%ymm0
 3be:	c4 41 45 fe f7       	vpaddd %ymm15,%ymm7,%ymm14
 3c3:	c5 3d fe c3          	vpaddd %ymm3,%ymm8,%ymm8
 3c7:	c5 fd 7f 44 24 c8    	vmovdqa %ymm0,-0x38(%rsp)
 3cd:	c5 cd 72 d6 02       	vpsrld $0x2,%ymm6,%ymm6
 3d2:	c4 c1 65 72 d0 02    	vpsrld $0x2,%ymm8,%ymm3
 3d8:	c4 41 2d fe d6       	vpaddd %ymm14,%ymm10,%ymm10
 3dd:	c4 41 35 fe ce       	vpaddd %ymm14,%ymm9,%ymm9
 3e2:	c5 fd 7f 5c 24 e8    	vmovdqa %ymm3,-0x18(%rsp)
 3e8:	c5 fd 6f c7          	vmovdqa %ymm7,%ymm0
 3ec:	c5 fd 6f d9          	vmovdqa %ymm1,%ymm3
 3f0:	c5 dd 72 d4 01       	vpsrld $0x1,%ymm4,%ymm4
 3f5:	c4 c1 6d 72 d1 02    	vpsrld $0x2,%ymm9,%ymm2
 3fb:	c4 c1 05 72 d5 01    	vpsrld $0x1,%ymm13,%ymm15
 401:	c4 c1 45 72 d4 01    	vpsrld $0x1,%ymm12,%ymm7
 407:	c4 c1 75 72 d2 02    	vpsrld $0x2,%ymm10,%ymm1
 40d:	e9 49 fd ff ff       	jmp    15b <candidate_block+0x15b>
