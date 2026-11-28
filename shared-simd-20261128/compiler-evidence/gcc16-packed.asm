
/home/kushal/Documents/Codex/2026-11-08/i/outputs/bayer-gray/middle-ground/gcc16-packed.o:     file format elf64-x86-64


Disassembly of section .text:

0000000000000000 <candidate_block>:
   0:	55                   	push   %rbp
   1:	48 8d 04 37          	lea    (%rdi,%rsi,1),%rax
   5:	c5 dd 76 e4          	vpcmpeqd %ymm4,%ymm4,%ymm4
   9:	c5 f9 71 d4 08       	vpsrlw $0x8,%xmm4,%xmm0
   e:	48 89 e5             	mov    %rsp,%rbp
  11:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  15:	48 81 ec a0 01 00 00 	sub    $0x1a0,%rsp
  1c:	c5 f9 db 70 01       	vpand  0x1(%rax),%xmm0,%xmm6
  21:	c5 79 db 28          	vpand  (%rax),%xmm0,%xmm13
  25:	64 4c 8b 0c 25 28 00 	mov    %fs:0x28,%r9
  2c:	00 00 
  2e:	4c 89 8c 24 98 01 00 	mov    %r9,0x198(%rsp)
  35:	00 
  36:	49 89 d1             	mov    %rdx,%r9
  39:	48 89 fa             	mov    %rdi,%rdx
  3c:	c5 79 db 58 ff       	vpand  -0x1(%rax),%xmm0,%xmm11
  41:	c5 79 db 47 01       	vpand  0x1(%rdi),%xmm0,%xmm8
  46:	48 29 f2             	sub    %rsi,%rdx
  49:	48 01 c6             	add    %rax,%rsi
  4c:	c5 79 db 77 02       	vpand  0x2(%rdi),%xmm0,%xmm14
  51:	c5 f9 db 7e 01       	vpand  0x1(%rsi),%xmm0,%xmm7
  56:	c5 79 db 26          	vpand  (%rsi),%xmm0,%xmm12
  5a:	c4 e2 7d 33 f6       	vpmovzxwd %xmm6,%ymm6
  5f:	c5 79 db 52 01       	vpand  0x1(%rdx),%xmm0,%xmm10
  64:	c5 f9 db 0f          	vpand  (%rdi),%xmm0,%xmm1
  68:	c4 42 7d 33 db       	vpmovzxwd %xmm11,%ymm11
  6d:	c5 f9 db 68 02       	vpand  0x2(%rax),%xmm0,%xmm5
  72:	c5 f9 db 5f ff       	vpand  -0x1(%rdi),%xmm0,%xmm3
  77:	c4 e2 7d 33 ff       	vpmovzxwd %xmm7,%ymm7
  7c:	c5 79 db 0a          	vpand  (%rdx),%xmm0,%xmm9
  80:	c4 42 7d 33 e4       	vpmovzxwd %xmm12,%ymm12
  85:	c4 42 7d 33 ed       	vpmovzxwd %xmm13,%ymm13
  8a:	c4 42 7d 33 c0       	vpmovzxwd %xmm8,%ymm8
  8f:	c4 42 7d 33 f6       	vpmovzxwd %xmm14,%ymm14
  94:	c4 42 7d 33 d2       	vpmovzxwd %xmm10,%ymm10
  99:	c4 e2 7d 33 c9       	vpmovzxwd %xmm1,%ymm1
  9e:	c4 e2 7d 33 ed       	vpmovzxwd %xmm5,%ymm5
  a3:	c4 e2 7d 33 db       	vpmovzxwd %xmm3,%ymm3
  a8:	c4 42 7d 33 c9       	vpmovzxwd %xmm9,%ymm9
  ad:	41 83 f8 01          	cmp    $0x1,%r8d
  b1:	0f 8e c9 03 00 00    	jle    480 <candidate_block+0x480>
  b7:	c4 41 35 fe fd       	vpaddd %ymm13,%ymm9,%ymm15
  bc:	c4 c1 65 fe d8       	vpaddd %ymm8,%ymm3,%ymm3
  c1:	c5 fd 6f d1          	vmovdqa %ymm1,%ymm2
  c5:	c5 7d 7f 84 24 20 01 	vmovdqa %ymm8,0x120(%rsp)
  cc:	00 00 
  ce:	c4 c1 05 72 d7 01    	vpsrld $0x1,%ymm15,%ymm15
  d4:	c4 c1 55 fe ed       	vpaddd %ymm13,%ymm5,%ymm5
  d9:	c5 2d fe d1          	vpaddd %ymm1,%ymm10,%ymm10
  dd:	c5 7d 7f 6c 24 40    	vmovdqa %ymm13,0x40(%rsp)
  e3:	c5 7d 7f 3c 24       	vmovdqa %ymm15,(%rsp)
  e8:	c5 85 72 d3 01       	vpsrld $0x1,%ymm3,%ymm15
  ed:	c4 41 55 fe c9       	vpaddd %ymm9,%ymm5,%ymm9
  f2:	c5 e5 fe df          	vpaddd %ymm7,%ymm3,%ymm3
  f6:	c5 cd fe c9          	vpaddd %ymm1,%ymm6,%ymm1
  fa:	c4 41 1d fe e3       	vpaddd %ymm11,%ymm12,%ymm12
  ff:	c5 d5 72 d5 01       	vpsrld $0x1,%ymm5,%ymm5
 104:	c5 7d 7f bc 24 00 01 	vmovdqa %ymm15,0x100(%rsp)
 10b:	00 00 
 10d:	c5 79 db 7a 02       	vpand  0x2(%rdx),%xmm0,%xmm15
 112:	c5 f9 db 46 ff       	vpand  -0x1(%rsi),%xmm0,%xmm0
 117:	c5 0d fe f6          	vpaddd %ymm6,%ymm14,%ymm14
 11b:	c5 fd 7f 6c 24 60    	vmovdqa %ymm5,0x60(%rsp)
 121:	c4 c1 75 fe cc       	vpaddd %ymm12,%ymm1,%ymm1
 126:	c4 41 2d fe d6       	vpaddd %ymm14,%ymm10,%ymm10
 12b:	c5 fd 7f b4 24 e0 00 	vmovdqa %ymm6,0xe0(%rsp)
 132:	00 00 
 134:	c4 42 7d 33 ff       	vpmovzxwd %xmm15,%ymm15
 139:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
 13e:	c4 c1 45 fe f8       	vpaddd %ymm8,%ymm7,%ymm7
 143:	c4 41 35 fe cf       	vpaddd %ymm15,%ymm9,%ymm9
 148:	c5 e5 fe d8          	vpaddd %ymm0,%ymm3,%ymm3
 14c:	c5 f5 72 d1 02       	vpsrld $0x2,%ymm1,%ymm1
 151:	c4 c1 35 72 d1 02    	vpsrld $0x2,%ymm9,%ymm9
 157:	c5 e5 72 d3 02       	vpsrld $0x2,%ymm3,%ymm3
 15c:	c5 fd 7f 8c 24 c0 00 	vmovdqa %ymm1,0xc0(%rsp)
 163:	00 00 
 165:	c5 7d 7f 4c 24 20    	vmovdqa %ymm9,0x20(%rsp)
 16b:	c4 c1 2d 72 d2 02    	vpsrld $0x2,%ymm10,%ymm10
 171:	c5 c5 72 d7 01       	vpsrld $0x1,%ymm7,%ymm7
 176:	c5 fd 7f 9c 24 40 01 	vmovdqa %ymm3,0x140(%rsp)
 17d:	00 00 
 17f:	45 85 c0             	test   %r8d,%r8d
 182:	0f 94 c0             	sete   %al
 185:	41 83 f8 03          	cmp    $0x3,%r8d
 189:	0f 94 c2             	sete   %dl
 18c:	08 d0                	or     %dl,%al
 18e:	0f 84 94 02 00 00    	je     428 <candidate_block+0x428>
 194:	c5 fd 6f 84 24 00 01 	vmovdqa 0x100(%rsp),%ymm0
 19b:	00 00 
 19d:	c5 7d 6f 2c 24       	vmovdqa (%rsp),%ymm13
 1a2:	ba 40 00 00 00       	mov    $0x40,%edx
 1a7:	c5 f1 ef c9          	vpxor  %xmm1,%xmm1,%xmm1
 1ab:	c5 f9 6e da          	vmovd  %edx,%xmm3
 1af:	ba 00 9f ab fd       	mov    $0xfdab9f00,%edx
 1b4:	c5 f9 6e ea          	vmovd  %edx,%xmm5
 1b8:	ba 86 4a 00 00       	mov    $0x4a86,%edx
 1bd:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 1c2:	c5 f9 6e f2          	vmovd  %edx,%xmm6
 1c6:	ba 00 01 08 00       	mov    $0x80100,%edx
 1cb:	c4 e2 7d 58 ed       	vpbroadcastd %xmm5,%ymm5
 1d0:	c5 79 6e c2          	vmovd  %edx,%xmm8
 1d4:	ba 87 40 00 00       	mov    $0x4087,%edx
 1d9:	c4 e2 7d 58 f6       	vpbroadcastd %xmm6,%ymm6
 1de:	c5 79 6e ca          	vmovd  %edx,%xmm9
 1e2:	ba 88 0c 00 00       	mov    $0xc88,%edx
 1e7:	c4 42 7d 58 c0       	vpbroadcastd %xmm8,%ymm8
 1ec:	c5 79 6e e2          	vmovd  %edx,%xmm12
 1f0:	ba de 20 00 00       	mov    $0x20de,%edx
 1f5:	c4 42 7d 58 c9       	vpbroadcastd %xmm9,%ymm9
 1fa:	c5 79 6e da          	vmovd  %edx,%xmm11
 1fe:	c4 c2 6d 40 d1       	vpmulld %ymm9,%ymm2,%ymm2
 203:	c4 42 7d 58 e4       	vpbroadcastd %xmm12,%ymm12
 208:	c4 42 7d 58 db       	vpbroadcastd %xmm11,%ymm11
 20d:	c4 42 15 40 ec       	vpmulld %ymm12,%ymm13,%ymm13
 212:	c4 c2 7d 40 c3       	vpmulld %ymm11,%ymm0,%ymm0
 217:	c4 c1 6d fe d0       	vpaddd %ymm8,%ymm2,%ymm2
 21c:	c4 c1 7d fe c5       	vpaddd %ymm13,%ymm0,%ymm0
 221:	c5 95 72 d4 11       	vpsrld $0x11,%ymm4,%ymm13
 226:	c5 fd fe c2          	vpaddd %ymm2,%ymm0,%ymm0
 22a:	c5 ed 72 d4 18       	vpsrld $0x18,%ymm4,%ymm2
 22f:	c5 fd 72 d0 09       	vpsrld $0x9,%ymm0,%ymm0
 234:	c5 fd fe c0          	vpaddd %ymm0,%ymm0,%ymm0
 238:	c4 c2 7d 39 c5       	vpminsd %ymm13,%ymm0,%ymm0
 23d:	c4 e2 7d 40 c6       	vpmulld %ymm6,%ymm0,%ymm0
 242:	c5 fd fe c5          	vpaddd %ymm5,%ymm0,%ymm0
 246:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 24b:	c5 fd fe c3          	vpaddd %ymm3,%ymm0,%ymm0
 24f:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 254:	c4 e2 7d 39 c2       	vpminsd %ymm2,%ymm0,%ymm0
 259:	c4 e2 75 3d d0       	vpmaxsd %ymm0,%ymm1,%ymm2
 25e:	84 c0                	test   %al,%al
 260:	0f 84 02 02 00 00    	je     468 <candidate_block+0x468>
 266:	c5 fd 6f 84 24 20 01 	vmovdqa 0x120(%rsp),%ymm0
 26d:	00 00 
 26f:	c5 7d 6f 6c 24 20    	vmovdqa 0x20(%rsp),%ymm13
 275:	c4 42 15 40 ec       	vpmulld %ymm12,%ymm13,%ymm13
 27a:	c4 c2 7d 40 c3       	vpmulld %ymm11,%ymm0,%ymm0
 27f:	c4 42 2d 40 d1       	vpmulld %ymm9,%ymm10,%ymm10
 284:	c4 c1 7d fe c5       	vpaddd %ymm13,%ymm0,%ymm0
 289:	c5 95 72 d4 11       	vpsrld $0x11,%ymm4,%ymm13
 28e:	c4 41 2d fe d0       	vpaddd %ymm8,%ymm10,%ymm10
 293:	c4 c1 7d fe c2       	vpaddd %ymm10,%ymm0,%ymm0
 298:	c5 ad 72 d4 18       	vpsrld $0x18,%ymm4,%ymm10
 29d:	c5 fd 72 d0 09       	vpsrld $0x9,%ymm0,%ymm0
 2a2:	c5 fd fe c0          	vpaddd %ymm0,%ymm0,%ymm0
 2a6:	c4 c2 7d 39 c5       	vpminsd %ymm13,%ymm0,%ymm0
 2ab:	c4 e2 7d 40 c6       	vpmulld %ymm6,%ymm0,%ymm0
 2b0:	c5 fd fe c5          	vpaddd %ymm5,%ymm0,%ymm0
 2b4:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 2b9:	c5 fd fe c3          	vpaddd %ymm3,%ymm0,%ymm0
 2bd:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 2c2:	c4 c2 7d 39 c2       	vpminsd %ymm10,%ymm0,%ymm0
 2c7:	c4 c3 7d 39 d2 01    	vextracti128 $0x1,%ymm2,%xmm10
 2cd:	c4 e2 75 3d c0       	vpmaxsd %ymm0,%ymm1,%ymm0
 2d2:	c4 c2 69 2b d2       	vpackusdw %xmm10,%xmm2,%xmm2
 2d7:	c4 c3 7d 39 c2 01    	vextracti128 $0x1,%ymm0,%xmm10
 2dd:	c4 c2 79 2b c2       	vpackusdw %xmm10,%xmm0,%xmm0
 2e2:	c5 7d 6f 94 24 e0 00 	vmovdqa 0xe0(%rsp),%ymm10
 2e9:	00 00 
 2eb:	c5 e9 67 d0          	vpackuswb %xmm0,%xmm2,%xmm2
 2ef:	c5 f9 73 da 08       	vpsrldq $0x8,%xmm2,%xmm0
 2f4:	c5 e9 60 d0          	vpunpcklbw %xmm0,%xmm2,%xmm2
 2f8:	c4 c1 7a 7f 11       	vmovdqu %xmm2,(%r9)
 2fd:	c5 fd 6f 94 24 c0 00 	vmovdqa 0xc0(%rsp),%ymm2
 304:	00 00 
 306:	84 c0                	test   %al,%al
 308:	0f 85 42 01 00 00    	jne    450 <candidate_block+0x450>
 30e:	c5 fd 6f 84 24 40 01 	vmovdqa 0x140(%rsp),%ymm0
 315:	00 00 
 317:	c5 7d 6f 6c 24 40    	vmovdqa 0x40(%rsp),%ymm13
 31d:	c4 42 15 40 eb       	vpmulld %ymm11,%ymm13,%ymm13
 322:	c4 c2 7d 40 c4       	vpmulld %ymm12,%ymm0,%ymm0
 327:	c4 c2 6d 40 d1       	vpmulld %ymm9,%ymm2,%ymm2
 32c:	c4 c1 7d fe c5       	vpaddd %ymm13,%ymm0,%ymm0
 331:	c5 95 72 d4 11       	vpsrld $0x11,%ymm4,%ymm13
 336:	c4 c1 6d fe d0       	vpaddd %ymm8,%ymm2,%ymm2
 33b:	c5 fd fe c2          	vpaddd %ymm2,%ymm0,%ymm0
 33f:	c5 ed 72 d4 18       	vpsrld $0x18,%ymm4,%ymm2
 344:	c5 fd 72 d0 09       	vpsrld $0x9,%ymm0,%ymm0
 349:	c5 fd fe c0          	vpaddd %ymm0,%ymm0,%ymm0
 34d:	c4 c2 7d 39 c5       	vpminsd %ymm13,%ymm0,%ymm0
 352:	c4 e2 7d 40 c6       	vpmulld %ymm6,%ymm0,%ymm0
 357:	c5 fd fe c5          	vpaddd %ymm5,%ymm0,%ymm0
 35b:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 360:	c5 fd fe c3          	vpaddd %ymm3,%ymm0,%ymm0
 364:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 369:	c4 e2 7d 39 c2       	vpminsd %ymm2,%ymm0,%ymm0
 36e:	c4 e2 75 3d d0       	vpmaxsd %ymm0,%ymm1,%ymm2
 373:	84 c0                	test   %al,%al
 375:	0f 85 c5 00 00 00    	jne    440 <candidate_block+0x440>
 37b:	c5 7d 6f 6c 24 60    	vmovdqa 0x60(%rsp),%ymm13
 381:	c5 fd 6f c7          	vmovdqa %ymm7,%ymm0
 385:	c4 c2 7d 40 c4       	vpmulld %ymm12,%ymm0,%ymm0
 38a:	c4 42 15 40 eb       	vpmulld %ymm11,%ymm13,%ymm13
 38f:	c4 42 2d 40 d1       	vpmulld %ymm9,%ymm10,%ymm10
 394:	c5 c5 72 d4 11       	vpsrld $0x11,%ymm4,%ymm7
 399:	c5 dd 72 d4 18       	vpsrld $0x18,%ymm4,%ymm4
 39e:	c4 c1 7d fe c5       	vpaddd %ymm13,%ymm0,%ymm0
 3a3:	c4 41 2d fe d0       	vpaddd %ymm8,%ymm10,%ymm10
 3a8:	c4 c1 7d fe c2       	vpaddd %ymm10,%ymm0,%ymm0
 3ad:	c5 fd 72 d0 09       	vpsrld $0x9,%ymm0,%ymm0
 3b2:	c5 fd fe c0          	vpaddd %ymm0,%ymm0,%ymm0
 3b6:	c4 e2 7d 39 c7       	vpminsd %ymm7,%ymm0,%ymm0
 3bb:	c4 e2 7d 40 c6       	vpmulld %ymm6,%ymm0,%ymm0
 3c0:	c5 fd fe c5          	vpaddd %ymm5,%ymm0,%ymm0
 3c4:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 3c9:	c5 fd fe c3          	vpaddd %ymm3,%ymm0,%ymm0
 3cd:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 3d2:	c4 e2 7d 39 c4       	vpminsd %ymm4,%ymm0,%ymm0
 3d7:	c4 e2 75 3d c8       	vpmaxsd %ymm0,%ymm1,%ymm1
 3dc:	c4 e3 7d 39 d0 01    	vextracti128 $0x1,%ymm2,%xmm0
 3e2:	c4 e2 69 2b d0       	vpackusdw %xmm0,%xmm2,%xmm2
 3e7:	c4 e3 7d 39 c8 01    	vextracti128 $0x1,%ymm1,%xmm0
 3ed:	c4 e2 71 2b c8       	vpackusdw %xmm0,%xmm1,%xmm1
 3f2:	c5 e9 67 d1          	vpackuswb %xmm1,%xmm2,%xmm2
 3f6:	c5 f9 73 da 08       	vpsrldq $0x8,%xmm2,%xmm0
 3fb:	c5 e9 60 d0          	vpunpcklbw %xmm0,%xmm2,%xmm2
 3ff:	c4 c1 7a 7f 14 09    	vmovdqu %xmm2,(%r9,%rcx,1)
 405:	48 8b 84 24 98 01 00 	mov    0x198(%rsp),%rax
 40c:	00 
 40d:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
 414:	00 00 
 416:	0f 85 2c 01 00 00    	jne    548 <candidate_block+0x548>
 41c:	c5 f8 77             	vzeroupper
 41f:	c9                   	leave
 420:	c3                   	ret
 421:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
 428:	c5 7d 6f ac 24 00 01 	vmovdqa 0x100(%rsp),%ymm13
 42f:	00 00 
 431:	c5 fd 6f 04 24       	vmovdqa (%rsp),%ymm0
 436:	e9 67 fd ff ff       	jmp    1a2 <candidate_block+0x1a2>
 43b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
 440:	c5 fd 6f 44 24 60    	vmovdqa 0x60(%rsp),%ymm0
 446:	c5 7d 6f ef          	vmovdqa %ymm7,%ymm13
 44a:	e9 36 ff ff ff       	jmp    385 <candidate_block+0x385>
 44f:	90                   	nop
 450:	c5 7d 6f ac 24 40 01 	vmovdqa 0x140(%rsp),%ymm13
 457:	00 00 
 459:	c5 fd 6f 44 24 40    	vmovdqa 0x40(%rsp),%ymm0
 45f:	e9 b9 fe ff ff       	jmp    31d <candidate_block+0x31d>
 464:	0f 1f 40 00          	nopl   0x0(%rax)
 468:	c5 7d 6f ac 24 20 01 	vmovdqa 0x120(%rsp),%ymm13
 46f:	00 00 
 471:	c5 fd 6f 44 24 20    	vmovdqa 0x20(%rsp),%ymm0
 477:	e9 f9 fd ff ff       	jmp    275 <candidate_block+0x275>
 47c:	0f 1f 40 00          	nopl   0x0(%rax)
 480:	c5 79 db 7a ff       	vpand  -0x1(%rdx),%xmm0,%xmm15
 485:	c5 25 fe de          	vpaddd %ymm6,%ymm11,%ymm11
 489:	c5 f9 db 46 02       	vpand  0x2(%rsi),%xmm0,%xmm0
 48e:	c5 fd 7f 8c 24 00 01 	vmovdqa %ymm1,0x100(%rsp)
 495:	00 00 
 497:	c4 c1 25 fe d2       	vpaddd %ymm10,%ymm11,%ymm2
 49c:	c5 0d fe f1          	vpaddd %ymm1,%ymm14,%ymm14
 4a0:	c4 c1 25 72 d3 01    	vpsrld $0x1,%ymm11,%ymm11
 4a6:	c5 7d 7f ac 24 c0 00 	vmovdqa %ymm13,0xc0(%rsp)
 4ad:	00 00 
 4af:	c4 42 7d 33 ff       	vpmovzxwd %xmm15,%ymm15
 4b4:	c5 c5 fe ed          	vpaddd %ymm5,%ymm7,%ymm5
 4b8:	c4 c1 65 fe d9       	vpaddd %ymm9,%ymm3,%ymm3
 4bd:	c5 7d 7f 5c 24 40    	vmovdqa %ymm11,0x40(%rsp)
 4c3:	c4 c1 6d fe d7       	vpaddd %ymm15,%ymm2,%ymm2
 4c8:	c4 c1 35 72 d6 01    	vpsrld $0x1,%ymm14,%ymm9
 4ce:	c4 41 4d fe d2       	vpaddd %ymm10,%ymm6,%ymm10
 4d3:	c5 fd 7f 74 24 60    	vmovdqa %ymm6,0x60(%rsp)
 4d9:	c5 ed 72 d2 02       	vpsrld $0x2,%ymm2,%ymm2
 4de:	c5 9d fe c9          	vpaddd %ymm1,%ymm12,%ymm1
 4e2:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
 4e7:	c5 7d 7f 8c 24 20 01 	vmovdqa %ymm9,0x120(%rsp)
 4ee:	00 00 
 4f0:	c5 fd 7f 14 24       	vmovdqa %ymm2,(%rsp)
 4f5:	c4 c1 3d fe d5       	vpaddd %ymm13,%ymm8,%ymm2
 4fa:	c4 41 0d fe f4       	vpaddd %ymm12,%ymm14,%ymm14
 4ff:	c4 c1 2d 72 d2 01    	vpsrld $0x1,%ymm10,%ymm10
 505:	c5 d5 fe ea          	vpaddd %ymm2,%ymm5,%ymm5
 509:	c5 e5 fe da          	vpaddd %ymm2,%ymm3,%ymm3
 50d:	c5 f5 72 d1 01       	vpsrld $0x1,%ymm1,%ymm1
 512:	c5 7d 7f 54 24 20    	vmovdqa %ymm10,0x20(%rsp)
 518:	c5 d5 72 d5 02       	vpsrld $0x2,%ymm5,%ymm5
 51d:	c5 0d fe f0          	vpaddd %ymm0,%ymm14,%ymm14
 521:	c4 41 7d 6f d0       	vmovdqa %ymm8,%ymm10
 526:	c5 fd 7f 8c 24 40 01 	vmovdqa %ymm1,0x140(%rsp)
 52d:	00 00 
 52f:	c5 fd 7f ac 24 e0 00 	vmovdqa %ymm5,0xe0(%rsp)
 536:	00 00 
 538:	c4 c1 45 72 d6 02    	vpsrld $0x2,%ymm14,%ymm7
 53e:	c5 ed 72 d3 02       	vpsrld $0x2,%ymm3,%ymm2
 543:	e9 37 fc ff ff       	jmp    17f <candidate_block+0x17f>
 548:	c5 f8 77             	vzeroupper
 54b:	e8 00 00 00 00       	call   550 <candidate_block+0x550>
