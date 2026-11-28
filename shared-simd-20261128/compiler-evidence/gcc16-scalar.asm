
/home/kushal/Documents/Codex/2026-11-08/i/outputs/bayer-gray/middle-ground/gcc16-scalar.o:     file format elf64-x86-64


Disassembly of section .text:

0000000000000000 <candidate_block>:
   0:	55                   	push   %rbp
   1:	48 89 f8             	mov    %rdi,%rax
   4:	48 89 d7             	mov    %rdx,%rdi
   7:	c5 e5 76 db          	vpcmpeqd %ymm3,%ymm3,%ymm3
   b:	48 8d 14 30          	lea    (%rax,%rsi,1),%rdx
   f:	c5 f9 71 d3 08       	vpsrlw $0x8,%xmm3,%xmm0
  14:	48 89 e5             	mov    %rsp,%rbp
  17:	41 57                	push   %r15
  19:	41 56                	push   %r14
  1b:	41 55                	push   %r13
  1d:	41 54                	push   %r12
  1f:	53                   	push   %rbx
  20:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  24:	48 81 ec e0 01 00 00 	sub    $0x1e0,%rsp
  2b:	c5 79 db 42 01       	vpand  0x1(%rdx),%xmm0,%xmm8
  30:	c5 79 db 32          	vpand  (%rdx),%xmm0,%xmm14
  34:	c5 79 db 5a ff       	vpand  -0x1(%rdx),%xmm0,%xmm11
  39:	c5 79 db 48 01       	vpand  0x1(%rax),%xmm0,%xmm9
  3e:	48 89 4c 24 18       	mov    %rcx,0x18(%rsp)
  43:	c5 79 db 78 02       	vpand  0x2(%rax),%xmm0,%xmm15
  48:	c5 f9 db 08          	vpand  (%rax),%xmm0,%xmm1
  4c:	c4 42 7d 33 c0       	vpmovzxwd %xmm8,%ymm8
  51:	c5 f9 db 72 02       	vpand  0x2(%rdx),%xmm0,%xmm6
  56:	c5 f9 db 68 ff       	vpand  -0x1(%rax),%xmm0,%xmm5
  5b:	c4 42 7d 33 db       	vpmovzxwd %xmm11,%ymm11
  60:	64 48 8b 0c 25 28 00 	mov    %fs:0x28,%rcx
  67:	00 00 
  69:	48 89 8c 24 d8 01 00 	mov    %rcx,0x1d8(%rsp)
  70:	00 
  71:	48 89 c1             	mov    %rax,%rcx
  74:	c4 42 7d 33 f6       	vpmovzxwd %xmm14,%ymm14
  79:	c4 42 7d 33 c9       	vpmovzxwd %xmm9,%ymm9
  7e:	c4 42 7d 33 ff       	vpmovzxwd %xmm15,%ymm15
  83:	c4 e2 7d 33 c9       	vpmovzxwd %xmm1,%ymm1
  88:	c4 e2 7d 33 f6       	vpmovzxwd %xmm6,%ymm6
  8d:	c4 e2 7d 33 ed       	vpmovzxwd %xmm5,%ymm5
  92:	48 29 f1             	sub    %rsi,%rcx
  95:	48 01 d6             	add    %rdx,%rsi
  98:	c5 f9 db 7e 01       	vpand  0x1(%rsi),%xmm0,%xmm7
  9d:	c5 79 db 26          	vpand  (%rsi),%xmm0,%xmm12
  a1:	c5 f9 db 61 01       	vpand  0x1(%rcx),%xmm0,%xmm4
  a6:	c5 79 db 11          	vpand  (%rcx),%xmm0,%xmm10
  aa:	c4 e2 7d 33 ff       	vpmovzxwd %xmm7,%ymm7
  af:	c4 42 7d 33 e4       	vpmovzxwd %xmm12,%ymm12
  b4:	c4 e2 7d 33 e4       	vpmovzxwd %xmm4,%ymm4
  b9:	c4 42 7d 33 d2       	vpmovzxwd %xmm10,%ymm10
  be:	41 83 f8 01          	cmp    $0x1,%r8d
  c2:	0f 8e 70 05 00 00    	jle    638 <candidate_block+0x638>
  c8:	c4 41 2d fe ee       	vpaddd %ymm14,%ymm10,%ymm13
  cd:	c4 c1 55 fe e9       	vpaddd %ymm9,%ymm5,%ymm5
  d2:	c5 fd 6f d1          	vmovdqa %ymm1,%ymm2
  d6:	c5 7d 7f 8c 24 60 01 	vmovdqa %ymm9,0x160(%rsp)
  dd:	00 00 
  df:	c4 c1 15 72 d5 01    	vpsrld $0x1,%ymm13,%ymm13
  e5:	c4 c1 4d fe f6       	vpaddd %ymm14,%ymm6,%ymm6
  ea:	c4 41 1d fe e3       	vpaddd %ymm11,%ymm12,%ymm12
  ef:	c5 7d 7f b4 24 80 00 	vmovdqa %ymm14,0x80(%rsp)
  f6:	00 00 
  f8:	c5 7d 7f 6c 24 40    	vmovdqa %ymm13,0x40(%rsp)
  fe:	c5 95 72 d5 01       	vpsrld $0x1,%ymm5,%ymm13
 103:	c4 41 4d fe d2       	vpaddd %ymm10,%ymm6,%ymm10
 108:	c5 d5 fe ef          	vpaddd %ymm7,%ymm5,%ymm5
 10c:	c5 7d 7f ac 24 40 01 	vmovdqa %ymm13,0x140(%rsp)
 113:	00 00 
 115:	c5 79 db 69 02       	vpand  0x2(%rcx),%xmm0,%xmm13
 11a:	c5 f9 db 46 ff       	vpand  -0x1(%rsi),%xmm0,%xmm0
 11f:	c4 41 05 fe f8       	vpaddd %ymm8,%ymm15,%ymm15
 124:	c5 7d 7f 84 24 20 01 	vmovdqa %ymm8,0x120(%rsp)
 12b:	00 00 
 12d:	c5 cd 72 d6 01       	vpsrld $0x1,%ymm6,%ymm6
 132:	c4 42 7d 33 ed       	vpmovzxwd %xmm13,%ymm13
 137:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
 13c:	c5 fd 7f b4 24 a0 00 	vmovdqa %ymm6,0xa0(%rsp)
 143:	00 00 
 145:	c4 41 2d fe d5       	vpaddd %ymm13,%ymm10,%ymm10
 14a:	c5 5d fe e9          	vpaddd %ymm1,%ymm4,%ymm13
 14e:	c5 bd fe c9          	vpaddd %ymm1,%ymm8,%ymm1
 152:	c5 d5 fe c0          	vpaddd %ymm0,%ymm5,%ymm0
 156:	c4 c1 2d 72 d2 02    	vpsrld $0x2,%ymm10,%ymm10
 15c:	c4 c1 75 fe cc       	vpaddd %ymm12,%ymm1,%ymm1
 161:	c4 41 15 fe ef       	vpaddd %ymm15,%ymm13,%ymm13
 166:	c5 fd 72 d0 02       	vpsrld $0x2,%ymm0,%ymm0
 16b:	c5 7d 7f 54 24 60    	vmovdqa %ymm10,0x60(%rsp)
 171:	c5 f5 72 d1 02       	vpsrld $0x2,%ymm1,%ymm1
 176:	c4 c1 45 fe e9       	vpaddd %ymm9,%ymm7,%ymm5
 17b:	c5 fd 7f 84 24 80 01 	vmovdqa %ymm0,0x180(%rsp)
 182:	00 00 
 184:	c4 c1 15 72 d5 02    	vpsrld $0x2,%ymm13,%ymm13
 18a:	c5 d5 72 d5 01       	vpsrld $0x1,%ymm5,%ymm5
 18f:	c5 fd 7f 8c 24 00 01 	vmovdqa %ymm1,0x100(%rsp)
 196:	00 00 
 198:	45 85 c0             	test   %r8d,%r8d
 19b:	0f 94 c2             	sete   %dl
 19e:	41 83 f8 03          	cmp    $0x3,%r8d
 1a2:	0f 94 c0             	sete   %al
 1a5:	08 c2                	or     %al,%dl
 1a7:	0f 84 23 04 00 00    	je     5d0 <candidate_block+0x5d0>
 1ad:	c5 fd 6f 8c 24 40 01 	vmovdqa 0x140(%rsp),%ymm1
 1b4:	00 00 
 1b6:	c5 fd 6f 64 24 40    	vmovdqa 0x40(%rsp),%ymm4
 1bc:	b8 40 00 00 00       	mov    $0x40,%eax
 1c1:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
 1c5:	c5 f9 6e f0          	vmovd  %eax,%xmm6
 1c9:	b8 00 9f ab fd       	mov    $0xfdab9f00,%eax
 1ce:	c5 f9 6e f8          	vmovd  %eax,%xmm7
 1d2:	b8 86 4a 00 00       	mov    $0x4a86,%eax
 1d7:	c4 e2 7d 58 f6       	vpbroadcastd %xmm6,%ymm6
 1dc:	c5 79 6e c0          	vmovd  %eax,%xmm8
 1e0:	b8 00 01 08 00       	mov    $0x80100,%eax
 1e5:	c4 e2 7d 58 ff       	vpbroadcastd %xmm7,%ymm7
 1ea:	c5 79 6e c8          	vmovd  %eax,%xmm9
 1ee:	b8 87 40 00 00       	mov    $0x4087,%eax
 1f3:	c4 42 7d 58 c0       	vpbroadcastd %xmm8,%ymm8
 1f8:	c5 79 6e d0          	vmovd  %eax,%xmm10
 1fc:	b8 88 0c 00 00       	mov    $0xc88,%eax
 201:	c4 42 7d 58 c9       	vpbroadcastd %xmm9,%ymm9
 206:	c5 79 6e e0          	vmovd  %eax,%xmm12
 20a:	b8 de 20 00 00       	mov    $0x20de,%eax
 20f:	c4 42 7d 58 d2       	vpbroadcastd %xmm10,%ymm10
 214:	c5 79 6e d8          	vmovd  %eax,%xmm11
 218:	c4 c2 6d 40 d2       	vpmulld %ymm10,%ymm2,%ymm2
 21d:	c4 42 7d 58 e4       	vpbroadcastd %xmm12,%ymm12
 222:	c4 42 7d 58 db       	vpbroadcastd %xmm11,%ymm11
 227:	c4 c2 5d 40 e4       	vpmulld %ymm12,%ymm4,%ymm4
 22c:	c4 c2 75 40 cb       	vpmulld %ymm11,%ymm1,%ymm1
 231:	c4 c1 6d fe d1       	vpaddd %ymm9,%ymm2,%ymm2
 236:	c5 f5 fe cc          	vpaddd %ymm4,%ymm1,%ymm1
 23a:	c5 dd 72 d3 18       	vpsrld $0x18,%ymm3,%ymm4
 23f:	c5 f5 fe ca          	vpaddd %ymm2,%ymm1,%ymm1
 243:	c5 f5 72 d1 09       	vpsrld $0x9,%ymm1,%ymm1
 248:	c5 f5 fe d1          	vpaddd %ymm1,%ymm1,%ymm2
 24c:	c5 f5 72 d3 11       	vpsrld $0x11,%ymm3,%ymm1
 251:	c4 e2 6d 39 d1       	vpminsd %ymm1,%ymm2,%ymm2
 256:	c4 c2 6d 40 d0       	vpmulld %ymm8,%ymm2,%ymm2
 25b:	c5 ed fe d7          	vpaddd %ymm7,%ymm2,%ymm2
 25f:	c5 ed 72 e2 0e       	vpsrad $0xe,%ymm2,%ymm2
 264:	c5 ed fe d6          	vpaddd %ymm6,%ymm2,%ymm2
 268:	c5 ed 72 e2 07       	vpsrad $0x7,%ymm2,%ymm2
 26d:	c4 e2 6d 39 d4       	vpminsd %ymm4,%ymm2,%ymm2
 272:	c4 e2 7d 3d e2       	vpmaxsd %ymm2,%ymm0,%ymm4
 277:	84 d2                	test   %dl,%dl
 279:	0f 84 a1 03 00 00    	je     620 <candidate_block+0x620>
 27f:	c5 fd 6f 8c 24 60 01 	vmovdqa 0x160(%rsp),%ymm1
 286:	00 00 
 288:	c5 fd 6f 54 24 60    	vmovdqa 0x60(%rsp),%ymm2
 28e:	c4 c2 6d 40 d4       	vpmulld %ymm12,%ymm2,%ymm2
 293:	c4 c2 75 40 cb       	vpmulld %ymm11,%ymm1,%ymm1
 298:	c4 e3 79 16 e0 03    	vpextrd $0x3,%xmm4,%eax
 29e:	c5 81 73 dc 04       	vpsrldq $0x4,%xmm4,%xmm15
 2a3:	c4 42 15 40 ea       	vpmulld %ymm10,%ymm13,%ymm13
 2a8:	c5 f9 7e e6          	vmovd  %xmm4,%esi
 2ac:	c5 89 73 dc 08       	vpsrldq $0x8,%xmm4,%xmm14
 2b1:	c4 43 01 21 ff 0e    	vinsertps $0xe,%xmm15,%xmm15,%xmm15
 2b7:	c4 43 09 21 f6 0e    	vinsertps $0xe,%xmm14,%xmm14,%xmm14
 2bd:	c5 f5 fe ca          	vpaddd %ymm2,%ymm1,%ymm1
 2c1:	c5 ed 72 d3 18       	vpsrld $0x18,%ymm3,%ymm2
 2c6:	c4 41 15 fe e9       	vpaddd %ymm9,%ymm13,%ymm13
 2cb:	c4 c1 75 fe cd       	vpaddd %ymm13,%ymm1,%ymm1
 2d0:	c5 95 72 d3 11       	vpsrld $0x11,%ymm3,%ymm13
 2d5:	c5 f5 72 d1 09       	vpsrld $0x9,%ymm1,%ymm1
 2da:	c5 f5 fe c9          	vpaddd %ymm1,%ymm1,%ymm1
 2de:	c4 c2 75 39 cd       	vpminsd %ymm13,%ymm1,%ymm1
 2e3:	c4 c2 75 40 c8       	vpmulld %ymm8,%ymm1,%ymm1
 2e8:	c5 f5 fe cf          	vpaddd %ymm7,%ymm1,%ymm1
 2ec:	c5 f5 72 e1 0e       	vpsrad $0xe,%ymm1,%ymm1
 2f1:	c5 f5 fe ce          	vpaddd %ymm6,%ymm1,%ymm1
 2f5:	c5 f5 72 e1 07       	vpsrad $0x7,%ymm1,%ymm1
 2fa:	c4 e2 75 39 ca       	vpminsd %ymm2,%ymm1,%ymm1
 2ff:	c5 f9 6e d6          	vmovd  %esi,%xmm2
 303:	c4 62 7d 3d e9       	vpmaxsd %ymm1,%ymm0,%ymm13
 308:	c4 e3 7d 39 e1 01    	vextracti128 $0x1,%ymm4,%xmm1
 30e:	c5 79 7e eb          	vmovd  %xmm13,%ebx
 312:	c4 43 79 16 eb 01    	vpextrd $0x1,%xmm13,%r11d
 318:	c5 f9 6f e1          	vmovdqa %xmm1,%xmm4
 31c:	c4 43 79 16 ea 02    	vpextrd $0x2,%xmm13,%r10d
 322:	c4 43 79 16 ec 03    	vpextrd $0x3,%xmm13,%r12d
 328:	c4 43 7d 39 ed 01    	vextracti128 $0x1,%ymm13,%xmm13
 32e:	c4 41 79 7e e9       	vmovd  %xmm13,%r9d
 333:	c4 43 79 16 ee 01    	vpextrd $0x1,%xmm13,%r14d
 339:	c4 e3 59 21 e4 0e    	vinsertps $0xe,%xmm4,%xmm4,%xmm4
 33f:	c4 43 79 16 e8 02    	vpextrd $0x2,%xmm13,%r8d
 345:	c4 63 79 16 e9 03    	vpextrd $0x3,%xmm13,%ecx
 34b:	c5 79 6e e8          	vmovd  %eax,%xmm13
 34f:	c4 c3 79 16 cd 01    	vpextrd $0x1,%xmm1,%r13d
 355:	c4 43 11 20 ec 01    	vpinsrb $0x1,%r12d,%xmm13,%xmm13
 35b:	c4 c3 79 16 cf 02    	vpextrd $0x2,%xmm1,%r15d
 361:	c5 f1 73 d9 0c       	vpsrldq $0xc,%xmm1,%xmm1
 366:	c5 79 7f 6c 24 30    	vmovdqa %xmm13,0x30(%rsp)
 36c:	c4 41 79 6e ed       	vmovd  %r13d,%xmm13
 371:	c4 e3 71 21 c9 0e    	vinsertps $0xe,%xmm1,%xmm1,%xmm1
 377:	c4 e3 69 20 d3 01    	vpinsrb $0x1,%ebx,%xmm2,%xmm2
 37d:	c4 43 11 20 ee 01    	vpinsrb $0x1,%r14d,%xmm13,%xmm13
 383:	c4 43 01 20 fb 01    	vpinsrb $0x1,%r11d,%xmm15,%xmm15
 389:	c4 43 09 20 f2 01    	vpinsrb $0x1,%r10d,%xmm14,%xmm14
 38f:	c5 79 7f 6c 24 20    	vmovdqa %xmm13,0x20(%rsp)
 395:	c4 41 79 6e ef       	vmovd  %r15d,%xmm13
 39a:	c4 c1 69 61 d7       	vpunpcklwd %xmm15,%xmm2,%xmm2
 39f:	c5 09 61 74 24 30    	vpunpcklwd 0x30(%rsp),%xmm14,%xmm14
 3a5:	c4 c3 59 20 e1 01    	vpinsrb $0x1,%r9d,%xmm4,%xmm4
 3ab:	c4 43 11 20 e8 01    	vpinsrb $0x1,%r8d,%xmm13,%xmm13
 3b1:	c5 d9 61 64 24 20    	vpunpcklwd 0x20(%rsp),%xmm4,%xmm4
 3b7:	c4 e3 71 20 c9 01    	vpinsrb $0x1,%ecx,%xmm1,%xmm1
 3bd:	c4 c1 69 62 d6       	vpunpckldq %xmm14,%xmm2,%xmm2
 3c2:	c5 11 61 e9          	vpunpcklwd %xmm1,%xmm13,%xmm13
 3c6:	c4 c1 59 62 e5       	vpunpckldq %xmm13,%xmm4,%xmm4
 3cb:	c5 e9 6c d4          	vpunpcklqdq %xmm4,%xmm2,%xmm2
 3cf:	c5 fd 6f a4 24 20 01 	vmovdqa 0x120(%rsp),%ymm4
 3d6:	00 00 
 3d8:	c5 fa 7f 17          	vmovdqu %xmm2,(%rdi)
 3dc:	c5 fd 6f 94 24 00 01 	vmovdqa 0x100(%rsp),%ymm2
 3e3:	00 00 
 3e5:	84 d2                	test   %dl,%dl
 3e7:	0f 85 13 02 00 00    	jne    600 <candidate_block+0x600>
 3ed:	c5 7d 6f ac 24 80 00 	vmovdqa 0x80(%rsp),%ymm13
 3f4:	00 00 
 3f6:	c5 fd 6f 8c 24 80 01 	vmovdqa 0x180(%rsp),%ymm1
 3fd:	00 00 
 3ff:	c4 42 15 40 eb       	vpmulld %ymm11,%ymm13,%ymm13
 404:	c4 c2 75 40 cc       	vpmulld %ymm12,%ymm1,%ymm1
 409:	c4 c2 6d 40 d2       	vpmulld %ymm10,%ymm2,%ymm2
 40e:	c4 c1 75 fe cd       	vpaddd %ymm13,%ymm1,%ymm1
 413:	c5 95 72 d3 11       	vpsrld $0x11,%ymm3,%ymm13
 418:	c4 c1 6d fe d1       	vpaddd %ymm9,%ymm2,%ymm2
 41d:	c5 f5 fe ca          	vpaddd %ymm2,%ymm1,%ymm1
 421:	c5 ed 72 d3 18       	vpsrld $0x18,%ymm3,%ymm2
 426:	c5 f5 72 d1 09       	vpsrld $0x9,%ymm1,%ymm1
 42b:	c5 f5 fe c9          	vpaddd %ymm1,%ymm1,%ymm1
 42f:	c4 c2 75 39 cd       	vpminsd %ymm13,%ymm1,%ymm1
 434:	c4 c2 75 40 c8       	vpmulld %ymm8,%ymm1,%ymm1
 439:	c5 f5 fe cf          	vpaddd %ymm7,%ymm1,%ymm1
 43d:	c5 f5 72 e1 0e       	vpsrad $0xe,%ymm1,%ymm1
 442:	c5 f5 fe ce          	vpaddd %ymm6,%ymm1,%ymm1
 446:	c5 f5 72 e1 07       	vpsrad $0x7,%ymm1,%ymm1
 44b:	c4 e2 75 39 ca       	vpminsd %ymm2,%ymm1,%ymm1
 450:	c4 e2 7d 3d d1       	vpmaxsd %ymm1,%ymm0,%ymm2
 455:	84 d2                	test   %dl,%dl
 457:	0f 85 8b 01 00 00    	jne    5e8 <candidate_block+0x5e8>
 45d:	c5 7d 6f ac 24 a0 00 	vmovdqa 0xa0(%rsp),%ymm13
 464:	00 00 
 466:	c5 fd 6f cd          	vmovdqa %ymm5,%ymm1
 46a:	c4 c2 75 40 cc       	vpmulld %ymm12,%ymm1,%ymm1
 46f:	c4 42 15 40 eb       	vpmulld %ymm11,%ymm13,%ymm13
 474:	c5 f9 6f ea          	vmovdqa %xmm2,%xmm5
 478:	c4 c2 5d 40 e2       	vpmulld %ymm10,%ymm4,%ymm4
 47d:	c4 e3 51 21 ed 0e    	vinsertps $0xe,%xmm5,%xmm5,%xmm5
 483:	c4 c1 75 fe cd       	vpaddd %ymm13,%ymm1,%ymm1
 488:	c4 c1 5d fe e1       	vpaddd %ymm9,%ymm4,%ymm4
 48d:	c5 f5 fe cc          	vpaddd %ymm4,%ymm1,%ymm1
 491:	c5 dd 72 d3 11       	vpsrld $0x11,%ymm3,%ymm4
 496:	c5 f5 72 d1 09       	vpsrld $0x9,%ymm1,%ymm1
 49b:	c5 e5 72 d3 18       	vpsrld $0x18,%ymm3,%ymm3
 4a0:	c5 f5 fe c9          	vpaddd %ymm1,%ymm1,%ymm1
 4a4:	c4 e2 75 39 cc       	vpminsd %ymm4,%ymm1,%ymm1
 4a9:	c4 c2 75 40 c8       	vpmulld %ymm8,%ymm1,%ymm1
 4ae:	c5 b9 73 da 04       	vpsrldq $0x4,%xmm2,%xmm8
 4b3:	c4 43 39 21 c0 0e    	vinsertps $0xe,%xmm8,%xmm8,%xmm8
 4b9:	c5 f5 fe cf          	vpaddd %ymm7,%ymm1,%ymm1
 4bd:	c5 f5 72 e1 0e       	vpsrad $0xe,%ymm1,%ymm1
 4c2:	c5 f5 fe ce          	vpaddd %ymm6,%ymm1,%ymm1
 4c6:	c5 c9 73 da 08       	vpsrldq $0x8,%xmm2,%xmm6
 4cb:	c5 f5 72 e1 07       	vpsrad $0x7,%ymm1,%ymm1
 4d0:	c4 e3 49 21 f6 0e    	vinsertps $0xe,%xmm6,%xmm6,%xmm6
 4d6:	c4 e2 75 39 cb       	vpminsd %ymm3,%ymm1,%ymm1
 4db:	c4 e2 7d 3d c1       	vpmaxsd %ymm1,%ymm0,%ymm0
 4e0:	c5 f1 73 da 0c       	vpsrldq $0xc,%xmm2,%xmm1
 4e5:	c4 e3 7d 39 d2 01    	vextracti128 $0x1,%ymm2,%xmm2
 4eb:	c5 f9 7e c3          	vmovd  %xmm0,%ebx
 4ef:	c4 c3 79 16 c3 01    	vpextrd $0x1,%xmm0,%r11d
 4f5:	c4 c3 79 16 c2 02    	vpextrd $0x2,%xmm0,%r10d
 4fb:	c5 c1 73 da 04       	vpsrldq $0x4,%xmm2,%xmm7
 500:	c4 e3 79 16 c1 03    	vpextrd $0x3,%xmm0,%ecx
 506:	c5 f9 7e d2          	vmovd  %xmm2,%edx
 50a:	c4 e3 7d 39 c0 01    	vextracti128 $0x1,%ymm0,%xmm0
 510:	c5 e1 73 da 08       	vpsrldq $0x8,%xmm2,%xmm3
 515:	c5 e9 73 da 0c       	vpsrldq $0xc,%xmm2,%xmm2
 51a:	c4 e3 79 16 c0 03    	vpextrd $0x3,%xmm0,%eax
 520:	c4 c1 79 7e c1       	vmovd  %xmm0,%r9d
 525:	c4 c3 79 16 c0 01    	vpextrd $0x1,%xmm0,%r8d
 52b:	c4 e3 79 16 c6 02    	vpextrd $0x2,%xmm0,%esi
 531:	c4 e3 69 21 e2 0e    	vinsertps $0xe,%xmm2,%xmm2,%xmm4
 537:	c4 e3 71 21 c9 0e    	vinsertps $0xe,%xmm1,%xmm1,%xmm1
 53d:	c5 f9 6e c2          	vmovd  %edx,%xmm0
 541:	c4 e3 41 21 ff 0e    	vinsertps $0xe,%xmm7,%xmm7,%xmm7
 547:	c4 e3 61 21 db 0e    	vinsertps $0xe,%xmm3,%xmm3,%xmm3
 54d:	c4 e3 71 20 c9 01    	vpinsrb $0x1,%ecx,%xmm1,%xmm1
 553:	c4 e3 59 20 e0 01    	vpinsrb $0x1,%eax,%xmm4,%xmm4
 559:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
 55e:	c4 e3 51 20 eb 01    	vpinsrb $0x1,%ebx,%xmm5,%xmm5
 564:	c4 43 39 20 c3 01    	vpinsrb $0x1,%r11d,%xmm8,%xmm8
 56a:	c4 c3 49 20 f2 01    	vpinsrb $0x1,%r10d,%xmm6,%xmm6
 570:	c4 c3 79 20 c1 01    	vpinsrb $0x1,%r9d,%xmm0,%xmm0
 576:	c4 c3 41 20 f8 01    	vpinsrb $0x1,%r8d,%xmm7,%xmm7
 57c:	c4 e3 61 20 de 01    	vpinsrb $0x1,%esi,%xmm3,%xmm3
 582:	c4 c1 51 61 d0       	vpunpcklwd %xmm8,%xmm5,%xmm2
 587:	c5 c9 61 f1          	vpunpcklwd %xmm1,%xmm6,%xmm6
 58b:	c5 f9 61 c7          	vpunpcklwd %xmm7,%xmm0,%xmm0
 58f:	c5 e1 61 dc          	vpunpcklwd %xmm4,%xmm3,%xmm3
 593:	c5 e9 62 ce          	vpunpckldq %xmm6,%xmm2,%xmm1
 597:	c5 f9 62 c3          	vpunpckldq %xmm3,%xmm0,%xmm0
 59b:	c5 f1 6c c0          	vpunpcklqdq %xmm0,%xmm1,%xmm0
 59f:	c5 fa 7f 04 07       	vmovdqu %xmm0,(%rdi,%rax,1)
 5a4:	48 8b 84 24 d8 01 00 	mov    0x1d8(%rsp),%rax
 5ab:	00 
 5ac:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
 5b3:	00 00 
 5b5:	0f 85 4c 01 00 00    	jne    707 <candidate_block+0x707>
 5bb:	c5 f8 77             	vzeroupper
 5be:	48 8d 65 d8          	lea    -0x28(%rbp),%rsp
 5c2:	5b                   	pop    %rbx
 5c3:	41 5c                	pop    %r12
 5c5:	41 5d                	pop    %r13
 5c7:	41 5e                	pop    %r14
 5c9:	41 5f                	pop    %r15
 5cb:	5d                   	pop    %rbp
 5cc:	c3                   	ret
 5cd:	0f 1f 00             	nopl   (%rax)
 5d0:	c5 fd 6f a4 24 40 01 	vmovdqa 0x140(%rsp),%ymm4
 5d7:	00 00 
 5d9:	c5 fd 6f 4c 24 40    	vmovdqa 0x40(%rsp),%ymm1
 5df:	e9 d8 fb ff ff       	jmp    1bc <candidate_block+0x1bc>
 5e4:	0f 1f 40 00          	nopl   0x0(%rax)
 5e8:	c5 fd 6f 8c 24 a0 00 	vmovdqa 0xa0(%rsp),%ymm1
 5ef:	00 00 
 5f1:	c5 7d 6f ed          	vmovdqa %ymm5,%ymm13
 5f5:	e9 70 fe ff ff       	jmp    46a <candidate_block+0x46a>
 5fa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
 600:	c5 fd 6f 8c 24 80 00 	vmovdqa 0x80(%rsp),%ymm1
 607:	00 00 
 609:	c5 7d 6f ac 24 80 01 	vmovdqa 0x180(%rsp),%ymm13
 610:	00 00 
 612:	e9 e8 fd ff ff       	jmp    3ff <candidate_block+0x3ff>
 617:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
 61e:	00 00 
 620:	c5 fd 6f 94 24 60 01 	vmovdqa 0x160(%rsp),%ymm2
 627:	00 00 
 629:	c5 fd 6f 4c 24 60    	vmovdqa 0x60(%rsp),%ymm1
 62f:	e9 5a fc ff ff       	jmp    28e <candidate_block+0x28e>
 634:	0f 1f 40 00          	nopl   0x0(%rax)
 638:	c5 79 db 69 ff       	vpand  -0x1(%rcx),%xmm0,%xmm13
 63d:	c4 41 25 fe d8       	vpaddd %ymm8,%ymm11,%ymm11
 642:	c5 05 fe f9          	vpaddd %ymm1,%ymm15,%ymm15
 646:	c5 fd 7f 8c 24 40 01 	vmovdqa %ymm1,0x140(%rsp)
 64d:	00 00 
 64f:	c5 a5 fe d4          	vpaddd %ymm4,%ymm11,%ymm2
 653:	c5 f9 db 46 02       	vpand  0x2(%rsi),%xmm0,%xmm0
 658:	c5 bd fe e4          	vpaddd %ymm4,%ymm8,%ymm4
 65c:	c5 7d 7f b4 24 00 01 	vmovdqa %ymm14,0x100(%rsp)
 663:	00 00 
 665:	c4 42 7d 33 ed       	vpmovzxwd %xmm13,%ymm13
 66a:	c5 9d fe c9          	vpaddd %ymm1,%ymm12,%ymm1
 66e:	c5 c5 fe f6          	vpaddd %ymm6,%ymm7,%ymm6
 672:	c5 7d 7f 84 24 a0 00 	vmovdqa %ymm8,0xa0(%rsp)
 679:	00 00 
 67b:	c4 c1 6d fe d5       	vpaddd %ymm13,%ymm2,%ymm2
 680:	c5 dd 72 d4 01       	vpsrld $0x1,%ymm4,%ymm4
 685:	c4 41 35 fe ee       	vpaddd %ymm14,%ymm9,%ymm13
 68a:	c5 f5 72 d1 01       	vpsrld $0x1,%ymm1,%ymm1
 68f:	c5 ed 72 d2 02       	vpsrld $0x2,%ymm2,%ymm2
 694:	c4 c1 55 fe ea       	vpaddd %ymm10,%ymm5,%ymm5
 699:	c5 fd 7f 64 24 60    	vmovdqa %ymm4,0x60(%rsp)
 69f:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
 6a4:	c4 c1 5d 72 d7 01    	vpsrld $0x1,%ymm15,%ymm4
 6aa:	c4 41 05 fe fc       	vpaddd %ymm12,%ymm15,%ymm15
 6af:	c5 fd 7f 8c 24 80 01 	vmovdqa %ymm1,0x180(%rsp)
 6b6:	00 00 
 6b8:	c4 c1 4d fe cd       	vpaddd %ymm13,%ymm6,%ymm1
 6bd:	c5 fd 7f 54 24 40    	vmovdqa %ymm2,0x40(%rsp)
 6c3:	c4 c1 25 72 d3 01    	vpsrld $0x1,%ymm11,%ymm11
 6c9:	c4 c1 55 fe d5       	vpaddd %ymm13,%ymm5,%ymm2
 6ce:	c5 f5 72 d1 02       	vpsrld $0x2,%ymm1,%ymm1
 6d3:	c5 05 fe f8          	vpaddd %ymm0,%ymm15,%ymm15
 6d7:	c5 fd 7f a4 24 60 01 	vmovdqa %ymm4,0x160(%rsp)
 6de:	00 00 
 6e0:	c4 41 7d 6f e9       	vmovdqa %ymm9,%ymm13
 6e5:	c5 7d 7f 9c 24 80 00 	vmovdqa %ymm11,0x80(%rsp)
 6ec:	00 00 
 6ee:	c4 c1 55 72 d7 02    	vpsrld $0x2,%ymm15,%ymm5
 6f4:	c5 ed 72 d2 02       	vpsrld $0x2,%ymm2,%ymm2
 6f9:	c5 fd 7f 8c 24 20 01 	vmovdqa %ymm1,0x120(%rsp)
 700:	00 00 
 702:	e9 91 fa ff ff       	jmp    198 <candidate_block+0x198>
 707:	c5 f8 77             	vzeroupper
 70a:	e8 00 00 00 00       	call   70f <candidate_block+0x70f>
