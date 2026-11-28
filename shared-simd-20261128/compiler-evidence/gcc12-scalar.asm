
/job/outputs/bayer-gray/middle-ground/gcc12-scalar.o:     file format elf64-x86-64


Disassembly of section .text:

0000000000000000 <candidate_block>:
   0:	55                   	push   %rbp
   1:	48 89 c8             	mov    %rcx,%rax
   4:	48 8d 0c 37          	lea    (%rdi,%rsi,1),%rcx
   8:	49 89 f9             	mov    %rdi,%r9
   b:	49 ba ff 00 ff 00 ff 	movabs $0xff00ff00ff00ff,%r10
  12:	00 ff 00 
  15:	49 29 f1             	sub    %rsi,%r9
  18:	48 01 ce             	add    %rcx,%rsi
  1b:	c4 c1 f9 6e da       	vmovq  %r10,%xmm3
  20:	48 89 e5             	mov    %rsp,%rbp
  23:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  27:	c5 e1 6c db          	vpunpcklqdq %xmm3,%xmm3,%xmm3
  2b:	48 81 ec 48 01 00 00 	sub    $0x148,%rsp
  32:	c5 e1 db 49 ff       	vpand  -0x1(%rcx),%xmm3,%xmm1
  37:	c5 e1 db 46 01       	vpand  0x1(%rsi),%xmm3,%xmm0
  3c:	c5 61 db 16          	vpand  (%rsi),%xmm3,%xmm10
  40:	c5 61 db 6f 02       	vpand  0x2(%rdi),%xmm3,%xmm13
  45:	c4 e2 7d 33 d1       	vpmovzxwd %xmm1,%ymm2
  4a:	c5 61 db 41 01       	vpand  0x1(%rcx),%xmm3,%xmm8
  4f:	c4 c1 61 db 61 01    	vpand  0x1(%r9),%xmm3,%xmm4
  55:	c5 e1 db 2f          	vpand  (%rdi),%xmm3,%xmm5
  59:	c5 e1 db 71 02       	vpand  0x2(%rcx),%xmm3,%xmm6
  5e:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
  63:	c5 fd 7f 54 24 a8    	vmovdqa %ymm2,-0x58(%rsp)
  69:	c5 61 db 4f ff       	vpand  -0x1(%rdi),%xmm3,%xmm9
  6e:	c5 e1 db 7f 01       	vpand  0x1(%rdi),%xmm3,%xmm7
  73:	c4 42 7d 33 d2       	vpmovzxwd %xmm10,%ymm10
  78:	c4 c1 61 db 09       	vpand  (%r9),%xmm3,%xmm1
  7d:	c5 61 db 19          	vpand  (%rcx),%xmm3,%xmm11
  81:	c4 42 7d 33 ed       	vpmovzxwd %xmm13,%ymm13
  86:	c4 42 7d 33 c0       	vpmovzxwd %xmm8,%ymm8
  8b:	c4 e2 7d 33 e4       	vpmovzxwd %xmm4,%ymm4
  90:	c4 e2 7d 33 ed       	vpmovzxwd %xmm5,%ymm5
  95:	c4 e2 7d 33 f6       	vpmovzxwd %xmm6,%ymm6
  9a:	c4 42 7d 33 c9       	vpmovzxwd %xmm9,%ymm9
  9f:	c4 e2 7d 33 ff       	vpmovzxwd %xmm7,%ymm7
  a4:	c4 e2 7d 33 c9       	vpmovzxwd %xmm1,%ymm1
  a9:	c4 42 7d 33 db       	vpmovzxwd %xmm11,%ymm11
  ae:	41 83 f8 01          	cmp    $0x1,%r8d
  b2:	0f 8e 98 05 00 00    	jle    650 <candidate_block+0x650>
  b8:	c5 2d fe 54 24 a8    	vpaddd -0x58(%rsp),%ymm10,%ymm10
  be:	c5 dd fe e5          	vpaddd %ymm5,%ymm4,%ymm4
  c2:	c5 7d 6f fd          	vmovdqa %ymm5,%ymm15
  c6:	c5 7d 7f 5c 24 08    	vmovdqa %ymm11,0x8(%rsp)
  cc:	c5 bd fe ed          	vpaddd %ymm5,%ymm8,%ymm5
  d0:	c5 35 fe f7          	vpaddd %ymm7,%ymm9,%ymm14
  d4:	c4 41 61 db 49 02    	vpand  0x2(%r9),%xmm3,%xmm9
  da:	c5 7d 7f 84 24 a8 00 	vmovdqa %ymm8,0xa8(%rsp)
  e1:	00 00 
  e3:	c4 c1 55 fe ea       	vpaddd %ymm10,%ymm5,%ymm5
  e8:	c5 e1 db 5e ff       	vpand  -0x1(%rsi),%xmm3,%xmm3
  ed:	c5 7d 7f 74 24 88    	vmovdqa %ymm14,-0x78(%rsp)
  f3:	c4 c1 4d fe f3       	vpaddd %ymm11,%ymm6,%ymm6
  f8:	c5 d5 72 d5 02       	vpsrld $0x2,%ymm5,%ymm5
  fd:	c4 c1 75 fe d3       	vpaddd %ymm11,%ymm1,%ymm2
 102:	c4 42 7d 33 c9       	vpmovzxwd %xmm9,%ymm9
 107:	c4 e2 7d 33 db       	vpmovzxwd %xmm3,%ymm3
 10c:	c5 cd fe c9          	vpaddd %ymm1,%ymm6,%ymm1
 110:	c4 41 15 fe e8       	vpaddd %ymm8,%ymm13,%ymm13
 115:	c5 fd 7f ac 24 88 00 	vmovdqa %ymm5,0x88(%rsp)
 11c:	00 00 
 11e:	c5 fd fe 6c 24 88    	vpaddd -0x78(%rsp),%ymm0,%ymm5
 124:	c4 c1 75 fe c9       	vpaddd %ymm9,%ymm1,%ymm1
 129:	c5 cd 72 d6 01       	vpsrld $0x1,%ymm6,%ymm6
 12e:	c4 c1 5d fe e5       	vpaddd %ymm13,%ymm4,%ymm4
 133:	c5 fd fe c7          	vpaddd %ymm7,%ymm0,%ymm0
 137:	c5 7d 6f e7          	vmovdqa %ymm7,%ymm12
 13b:	c5 fd 7f 74 24 28    	vmovdqa %ymm6,0x28(%rsp)
 141:	c5 ed 72 d2 01       	vpsrld $0x1,%ymm2,%ymm2
 146:	c4 c1 0d 72 d6 01    	vpsrld $0x1,%ymm14,%ymm14
 14c:	c5 d5 fe db          	vpaddd %ymm3,%ymm5,%ymm3
 150:	c5 e5 72 d3 02       	vpsrld $0x2,%ymm3,%ymm3
 155:	c5 f5 72 d1 02       	vpsrld $0x2,%ymm1,%ymm1
 15a:	c5 dd 72 d4 02       	vpsrld $0x2,%ymm4,%ymm4
 15f:	c5 fd 72 d0 01       	vpsrld $0x1,%ymm0,%ymm0
 164:	c5 fd 7f 9c 24 08 01 	vmovdqa %ymm3,0x108(%rsp)
 16b:	00 00 
 16d:	45 85 c0             	test   %r8d,%r8d
 170:	40 0f 94 c6          	sete   %sil
 174:	41 83 f8 03          	cmp    $0x3,%r8d
 178:	0f 94 c1             	sete   %cl
 17b:	40 08 ce             	or     %cl,%sil
 17e:	74 0c                	je     18c <candidate_block+0x18c>
 180:	c5 fd 6f da          	vmovdqa %ymm2,%ymm3
 184:	c5 7d 7f f2          	vmovdqa %ymm14,%ymm2
 188:	c5 7d 6f f3          	vmovdqa %ymm3,%ymm14
 18c:	b9 de 20 00 00       	mov    $0x20de,%ecx
 191:	c5 f9 6e d9          	vmovd  %ecx,%xmm3
 195:	b9 88 0c 00 00       	mov    $0xc88,%ecx
 19a:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 19f:	c4 e2 6d 40 d3       	vpmulld %ymm3,%ymm2,%ymm2
 1a4:	c5 f9 6e d9          	vmovd  %ecx,%xmm3
 1a8:	b9 87 40 00 00       	mov    $0x4087,%ecx
 1ad:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 1b2:	c4 62 0d 40 f3       	vpmulld %ymm3,%ymm14,%ymm14
 1b7:	c5 f9 6e d9          	vmovd  %ecx,%xmm3
 1bb:	b9 00 01 08 00       	mov    $0x80100,%ecx
 1c0:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 1c5:	c4 62 05 40 fb       	vpmulld %ymm3,%ymm15,%ymm15
 1ca:	c5 f9 6e d9          	vmovd  %ecx,%xmm3
 1ce:	b9 ff 7f 00 00       	mov    $0x7fff,%ecx
 1d3:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 1d8:	c4 c1 6d fe d6       	vpaddd %ymm14,%ymm2,%ymm2
 1dd:	c5 05 fe fb          	vpaddd %ymm3,%ymm15,%ymm15
 1e1:	c4 c1 6d fe d7       	vpaddd %ymm15,%ymm2,%ymm2
 1e6:	c5 ed 72 d2 09       	vpsrld $0x9,%ymm2,%ymm2
 1eb:	c5 ed fe da          	vpaddd %ymm2,%ymm2,%ymm3
 1ef:	c5 f9 6e d1          	vmovd  %ecx,%xmm2
 1f3:	b9 86 4a 00 00       	mov    $0x4a86,%ecx
 1f8:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 1fd:	c4 e2 65 39 da       	vpminsd %ymm2,%ymm3,%ymm3
 202:	c5 f9 6e d1          	vmovd  %ecx,%xmm2
 206:	b9 00 9f ab fd       	mov    $0xfdab9f00,%ecx
 20b:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 210:	c4 e2 65 40 da       	vpmulld %ymm2,%ymm3,%ymm3
 215:	c5 f9 6e d1          	vmovd  %ecx,%xmm2
 219:	b9 40 00 00 00       	mov    $0x40,%ecx
 21e:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 223:	c5 e5 fe da          	vpaddd %ymm2,%ymm3,%ymm3
 227:	c5 f9 6e d1          	vmovd  %ecx,%xmm2
 22b:	b9 ff 00 00 00       	mov    $0xff,%ecx
 230:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 235:	c5 e5 72 e3 0e       	vpsrad $0xe,%ymm3,%ymm3
 23a:	c5 e5 fe da          	vpaddd %ymm2,%ymm3,%ymm3
 23e:	c5 f9 6e d1          	vmovd  %ecx,%xmm2
 242:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 247:	c5 e5 72 e3 07       	vpsrad $0x7,%ymm3,%ymm3
 24c:	c4 e2 65 39 da       	vpminsd %ymm2,%ymm3,%ymm3
 251:	c5 e9 ef d2          	vpxor  %xmm2,%xmm2,%xmm2
 255:	c4 e2 6d 3d d3       	vpmaxsd %ymm3,%ymm2,%ymm2
 25a:	40 84 f6             	test   %sil,%sil
 25d:	74 0c                	je     26b <candidate_block+0x26b>
 25f:	c5 fd 6f d9          	vmovdqa %ymm1,%ymm3
 263:	c5 7d 7f e1          	vmovdqa %ymm12,%ymm1
 267:	c5 7d 6f e3          	vmovdqa %ymm3,%ymm12
 26b:	b9 de 20 00 00       	mov    $0x20de,%ecx
 270:	c5 fd 6f 6c 24 08    	vmovdqa 0x8(%rsp),%ymm5
 276:	c5 f9 6e d9          	vmovd  %ecx,%xmm3
 27a:	b9 88 0c 00 00       	mov    $0xc88,%ecx
 27f:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 284:	c4 e2 75 40 cb       	vpmulld %ymm3,%ymm1,%ymm1
 289:	c5 f9 6e d9          	vmovd  %ecx,%xmm3
 28d:	b9 87 40 00 00       	mov    $0x4087,%ecx
 292:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 297:	c4 62 1d 40 e3       	vpmulld %ymm3,%ymm12,%ymm12
 29c:	c5 f9 6e d9          	vmovd  %ecx,%xmm3
 2a0:	b9 00 01 08 00       	mov    $0x80100,%ecx
 2a5:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 2aa:	c4 e2 5d 40 e3       	vpmulld %ymm3,%ymm4,%ymm4
 2af:	c5 f9 6e d9          	vmovd  %ecx,%xmm3
 2b3:	b9 ff 7f 00 00       	mov    $0x7fff,%ecx
 2b8:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 2bd:	c4 c1 75 fe cc       	vpaddd %ymm12,%ymm1,%ymm1
 2c2:	c5 dd fe e3          	vpaddd %ymm3,%ymm4,%ymm4
 2c6:	c5 f9 6e d9          	vmovd  %ecx,%xmm3
 2ca:	b9 86 4a 00 00       	mov    $0x4a86,%ecx
 2cf:	c5 f5 fe cc          	vpaddd %ymm4,%ymm1,%ymm1
 2d3:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 2d8:	c5 fd 6f a4 24 88 00 	vmovdqa 0x88(%rsp),%ymm4
 2df:	00 00 
 2e1:	c5 f5 72 d1 09       	vpsrld $0x9,%ymm1,%ymm1
 2e6:	c5 f5 fe c9          	vpaddd %ymm1,%ymm1,%ymm1
 2ea:	c4 e2 75 39 cb       	vpminsd %ymm3,%ymm1,%ymm1
 2ef:	c5 f9 6e d9          	vmovd  %ecx,%xmm3
 2f3:	b9 00 9f ab fd       	mov    $0xfdab9f00,%ecx
 2f8:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 2fd:	c4 e2 75 40 cb       	vpmulld %ymm3,%ymm1,%ymm1
 302:	c5 f9 6e d9          	vmovd  %ecx,%xmm3
 306:	b9 40 00 00 00       	mov    $0x40,%ecx
 30b:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 310:	c5 f5 fe cb          	vpaddd %ymm3,%ymm1,%ymm1
 314:	c5 f9 6e d9          	vmovd  %ecx,%xmm3
 318:	b9 ff 00 00 00       	mov    $0xff,%ecx
 31d:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 322:	c5 f5 72 e1 0e       	vpsrad $0xe,%ymm1,%ymm1
 327:	c5 f5 fe cb          	vpaddd %ymm3,%ymm1,%ymm1
 32b:	c5 f9 6e d9          	vmovd  %ecx,%xmm3
 32f:	c5 f9 7e d1          	vmovd  %xmm2,%ecx
 333:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 338:	c5 f5 72 e1 07       	vpsrad $0x7,%ymm1,%ymm1
 33d:	88 0a                	mov    %cl,(%rdx)
 33f:	c4 e2 75 39 cb       	vpminsd %ymm3,%ymm1,%ymm1
 344:	c5 e1 ef db          	vpxor  %xmm3,%xmm3,%xmm3
 348:	c4 e2 65 3d c9       	vpmaxsd %ymm1,%ymm3,%ymm1
 34d:	c5 fd 6f 5c 24 28    	vmovdqa 0x28(%rsp),%ymm3
 353:	c5 f9 7e c9          	vmovd  %xmm1,%ecx
 357:	88 4a 01             	mov    %cl,0x1(%rdx)
 35a:	c4 e3 79 16 d1 01    	vpextrd $0x1,%xmm2,%ecx
 360:	88 4a 02             	mov    %cl,0x2(%rdx)
 363:	c4 e3 79 16 c9 01    	vpextrd $0x1,%xmm1,%ecx
 369:	88 4a 03             	mov    %cl,0x3(%rdx)
 36c:	c4 e3 79 16 d1 02    	vpextrd $0x2,%xmm2,%ecx
 372:	88 4a 04             	mov    %cl,0x4(%rdx)
 375:	c4 e3 79 16 c9 02    	vpextrd $0x2,%xmm1,%ecx
 37b:	88 4a 05             	mov    %cl,0x5(%rdx)
 37e:	c4 e3 79 16 d1 03    	vpextrd $0x3,%xmm2,%ecx
 384:	c4 e3 7d 39 d2 01    	vextracti128 $0x1,%ymm2,%xmm2
 38a:	88 4a 06             	mov    %cl,0x6(%rdx)
 38d:	c4 e3 79 16 c9 03    	vpextrd $0x3,%xmm1,%ecx
 393:	c4 e3 7d 39 c9 01    	vextracti128 $0x1,%ymm1,%xmm1
 399:	88 4a 07             	mov    %cl,0x7(%rdx)
 39c:	c5 f9 7e d1          	vmovd  %xmm2,%ecx
 3a0:	88 4a 08             	mov    %cl,0x8(%rdx)
 3a3:	c5 f9 7e c9          	vmovd  %xmm1,%ecx
 3a7:	88 4a 09             	mov    %cl,0x9(%rdx)
 3aa:	c4 e3 79 16 d1 01    	vpextrd $0x1,%xmm2,%ecx
 3b0:	88 4a 0a             	mov    %cl,0xa(%rdx)
 3b3:	c4 e3 79 16 c9 01    	vpextrd $0x1,%xmm1,%ecx
 3b9:	88 4a 0b             	mov    %cl,0xb(%rdx)
 3bc:	c4 e3 79 16 d1 02    	vpextrd $0x2,%xmm2,%ecx
 3c2:	88 4a 0c             	mov    %cl,0xc(%rdx)
 3c5:	c4 e3 79 16 c9 02    	vpextrd $0x2,%xmm1,%ecx
 3cb:	88 4a 0d             	mov    %cl,0xd(%rdx)
 3ce:	c4 e3 79 16 d1 03    	vpextrd $0x3,%xmm2,%ecx
 3d4:	c5 fd 6f 94 24 a8 00 	vmovdqa 0xa8(%rsp),%ymm2
 3db:	00 00 
 3dd:	88 4a 0e             	mov    %cl,0xe(%rdx)
 3e0:	c4 e3 79 16 c9 03    	vpextrd $0x3,%xmm1,%ecx
 3e6:	c5 fd 6f 8c 24 08 01 	vmovdqa 0x108(%rsp),%ymm1
 3ed:	00 00 
 3ef:	88 4a 0f             	mov    %cl,0xf(%rdx)
 3f2:	40 84 f6             	test   %sil,%sil
 3f5:	74 0c                	je     403 <candidate_block+0x403>
 3f7:	c5 fd 6f f5          	vmovdqa %ymm5,%ymm6
 3fb:	c5 fd 6f e9          	vmovdqa %ymm1,%ymm5
 3ff:	c5 fd 6f ce          	vmovdqa %ymm6,%ymm1
 403:	b9 88 0c 00 00       	mov    $0xc88,%ecx
 408:	c5 f9 6e f1          	vmovd  %ecx,%xmm6
 40c:	b9 de 20 00 00       	mov    $0x20de,%ecx
 411:	c4 e2 7d 58 f6       	vpbroadcastd %xmm6,%ymm6
 416:	c4 e2 75 40 ce       	vpmulld %ymm6,%ymm1,%ymm1
 41b:	c5 f9 6e f1          	vmovd  %ecx,%xmm6
 41f:	b9 87 40 00 00       	mov    $0x4087,%ecx
 424:	c4 e2 7d 58 f6       	vpbroadcastd %xmm6,%ymm6
 429:	c4 e2 55 40 ee       	vpmulld %ymm6,%ymm5,%ymm5
 42e:	c5 f5 fe cd          	vpaddd %ymm5,%ymm1,%ymm1
 432:	c5 f9 6e e9          	vmovd  %ecx,%xmm5
 436:	b9 00 01 08 00       	mov    $0x80100,%ecx
 43b:	c4 e2 7d 58 ed       	vpbroadcastd %xmm5,%ymm5
 440:	c4 e2 5d 40 e5       	vpmulld %ymm5,%ymm4,%ymm4
 445:	c5 f9 6e e9          	vmovd  %ecx,%xmm5
 449:	b9 ff 7f 00 00       	mov    $0x7fff,%ecx
 44e:	c4 e2 7d 58 ed       	vpbroadcastd %xmm5,%ymm5
 453:	c5 dd fe e5          	vpaddd %ymm5,%ymm4,%ymm4
 457:	c5 f5 fe cc          	vpaddd %ymm4,%ymm1,%ymm1
 45b:	c5 f9 6e e1          	vmovd  %ecx,%xmm4
 45f:	b9 86 4a 00 00       	mov    $0x4a86,%ecx
 464:	c5 f5 72 d1 09       	vpsrld $0x9,%ymm1,%ymm1
 469:	c4 e2 7d 58 e4       	vpbroadcastd %xmm4,%ymm4
 46e:	c5 f5 fe c9          	vpaddd %ymm1,%ymm1,%ymm1
 472:	c4 e2 75 39 cc       	vpminsd %ymm4,%ymm1,%ymm1
 477:	c5 f9 6e e1          	vmovd  %ecx,%xmm4
 47b:	b9 00 9f ab fd       	mov    $0xfdab9f00,%ecx
 480:	c4 e2 7d 58 e4       	vpbroadcastd %xmm4,%ymm4
 485:	c4 e2 75 40 cc       	vpmulld %ymm4,%ymm1,%ymm1
 48a:	c5 f9 6e e1          	vmovd  %ecx,%xmm4
 48e:	b9 40 00 00 00       	mov    $0x40,%ecx
 493:	c4 e2 7d 58 e4       	vpbroadcastd %xmm4,%ymm4
 498:	c5 f5 fe cc          	vpaddd %ymm4,%ymm1,%ymm1
 49c:	c5 f9 6e e1          	vmovd  %ecx,%xmm4
 4a0:	b9 ff 00 00 00       	mov    $0xff,%ecx
 4a5:	c4 e2 7d 58 e4       	vpbroadcastd %xmm4,%ymm4
 4aa:	c5 f5 72 e1 0e       	vpsrad $0xe,%ymm1,%ymm1
 4af:	c5 f5 fe cc          	vpaddd %ymm4,%ymm1,%ymm1
 4b3:	c5 f9 6e e1          	vmovd  %ecx,%xmm4
 4b7:	c4 e2 7d 58 e4       	vpbroadcastd %xmm4,%ymm4
 4bc:	c5 f5 72 e1 07       	vpsrad $0x7,%ymm1,%ymm1
 4c1:	c4 e2 75 39 cc       	vpminsd %ymm4,%ymm1,%ymm1
 4c6:	c5 d9 ef e4          	vpxor  %xmm4,%xmm4,%xmm4
 4ca:	c4 e2 5d 3d c9       	vpmaxsd %ymm1,%ymm4,%ymm1
 4cf:	40 84 f6             	test   %sil,%sil
 4d2:	74 0c                	je     4e0 <candidate_block+0x4e0>
 4d4:	c5 fd 6f e3          	vmovdqa %ymm3,%ymm4
 4d8:	c5 fd 6f d8          	vmovdqa %ymm0,%ymm3
 4dc:	c5 fd 6f c4          	vmovdqa %ymm4,%ymm0
 4e0:	b9 88 0c 00 00       	mov    $0xc88,%ecx
 4e5:	48 01 d0             	add    %rdx,%rax
 4e8:	c5 f9 7e ca          	vmovd  %xmm1,%edx
 4ec:	c5 f9 6e e1          	vmovd  %ecx,%xmm4
 4f0:	b9 de 20 00 00       	mov    $0x20de,%ecx
 4f5:	88 10                	mov    %dl,(%rax)
 4f7:	c4 e2 7d 58 e4       	vpbroadcastd %xmm4,%ymm4
 4fc:	c4 e2 7d 40 c4       	vpmulld %ymm4,%ymm0,%ymm0
 501:	c5 f9 6e e1          	vmovd  %ecx,%xmm4
 505:	b9 87 40 00 00       	mov    $0x4087,%ecx
 50a:	c4 e2 7d 58 e4       	vpbroadcastd %xmm4,%ymm4
 50f:	c4 e2 65 40 dc       	vpmulld %ymm4,%ymm3,%ymm3
 514:	c5 fd fe c3          	vpaddd %ymm3,%ymm0,%ymm0
 518:	c5 f9 6e d9          	vmovd  %ecx,%xmm3
 51c:	b9 00 01 08 00       	mov    $0x80100,%ecx
 521:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 526:	c4 e2 6d 40 d3       	vpmulld %ymm3,%ymm2,%ymm2
 52b:	c5 f9 6e d9          	vmovd  %ecx,%xmm3
 52f:	b9 ff 7f 00 00       	mov    $0x7fff,%ecx
 534:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 539:	c5 ed fe d3          	vpaddd %ymm3,%ymm2,%ymm2
 53d:	c5 fd fe c2          	vpaddd %ymm2,%ymm0,%ymm0
 541:	c5 f9 6e d1          	vmovd  %ecx,%xmm2
 545:	b9 86 4a 00 00       	mov    $0x4a86,%ecx
 54a:	c5 fd 72 d0 09       	vpsrld $0x9,%ymm0,%ymm0
 54f:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 554:	c5 fd fe c0          	vpaddd %ymm0,%ymm0,%ymm0
 558:	c4 e2 7d 39 c2       	vpminsd %ymm2,%ymm0,%ymm0
 55d:	c5 f9 6e d1          	vmovd  %ecx,%xmm2
 561:	b9 00 9f ab fd       	mov    $0xfdab9f00,%ecx
 566:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 56b:	c4 e2 7d 40 c2       	vpmulld %ymm2,%ymm0,%ymm0
 570:	c5 f9 6e d1          	vmovd  %ecx,%xmm2
 574:	b9 40 00 00 00       	mov    $0x40,%ecx
 579:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 57e:	c5 fd fe c2          	vpaddd %ymm2,%ymm0,%ymm0
 582:	c5 f9 6e d1          	vmovd  %ecx,%xmm2
 586:	b9 ff 00 00 00       	mov    $0xff,%ecx
 58b:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 590:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 595:	c5 fd fe c2          	vpaddd %ymm2,%ymm0,%ymm0
 599:	c5 f9 6e d1          	vmovd  %ecx,%xmm2
 59d:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 5a2:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 5a7:	c4 e2 7d 39 c2       	vpminsd %ymm2,%ymm0,%ymm0
 5ac:	c5 e9 ef d2          	vpxor  %xmm2,%xmm2,%xmm2
 5b0:	c4 e2 6d 3d c0       	vpmaxsd %ymm0,%ymm2,%ymm0
 5b5:	c5 f9 7e c2          	vmovd  %xmm0,%edx
 5b9:	88 50 01             	mov    %dl,0x1(%rax)
 5bc:	c4 e3 79 16 ca 01    	vpextrd $0x1,%xmm1,%edx
 5c2:	88 50 02             	mov    %dl,0x2(%rax)
 5c5:	c4 e3 79 16 c2 01    	vpextrd $0x1,%xmm0,%edx
 5cb:	88 50 03             	mov    %dl,0x3(%rax)
 5ce:	c4 e3 79 16 ca 02    	vpextrd $0x2,%xmm1,%edx
 5d4:	88 50 04             	mov    %dl,0x4(%rax)
 5d7:	c4 e3 79 16 c2 02    	vpextrd $0x2,%xmm0,%edx
 5dd:	88 50 05             	mov    %dl,0x5(%rax)
 5e0:	c4 e3 79 16 ca 03    	vpextrd $0x3,%xmm1,%edx
 5e6:	c4 e3 7d 39 c9 01    	vextracti128 $0x1,%ymm1,%xmm1
 5ec:	88 50 06             	mov    %dl,0x6(%rax)
 5ef:	c4 e3 79 16 c2 03    	vpextrd $0x3,%xmm0,%edx
 5f5:	c4 e3 7d 39 c0 01    	vextracti128 $0x1,%ymm0,%xmm0
 5fb:	88 50 07             	mov    %dl,0x7(%rax)
 5fe:	c5 f9 7e ca          	vmovd  %xmm1,%edx
 602:	88 50 08             	mov    %dl,0x8(%rax)
 605:	c5 f9 7e c2          	vmovd  %xmm0,%edx
 609:	88 50 09             	mov    %dl,0x9(%rax)
 60c:	c4 e3 79 16 ca 01    	vpextrd $0x1,%xmm1,%edx
 612:	88 50 0a             	mov    %dl,0xa(%rax)
 615:	c4 e3 79 16 c2 01    	vpextrd $0x1,%xmm0,%edx
 61b:	88 50 0b             	mov    %dl,0xb(%rax)
 61e:	c4 e3 79 16 ca 02    	vpextrd $0x2,%xmm1,%edx
 624:	88 50 0c             	mov    %dl,0xc(%rax)
 627:	c4 e3 79 16 c2 02    	vpextrd $0x2,%xmm0,%edx
 62d:	88 50 0d             	mov    %dl,0xd(%rax)
 630:	c4 e3 79 16 ca 03    	vpextrd $0x3,%xmm1,%edx
 636:	88 50 0e             	mov    %dl,0xe(%rax)
 639:	c4 e3 79 16 c2 03    	vpextrd $0x3,%xmm0,%edx
 63f:	88 50 0f             	mov    %dl,0xf(%rax)
 642:	c5 f8 77             	vzeroupper
 645:	c9                   	leave
 646:	c3                   	ret
 647:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
 64e:	00 00 
 650:	c4 41 61 db 61 ff    	vpand  -0x1(%r9),%xmm3,%xmm12
 656:	c4 41 45 fe fb       	vpaddd %ymm11,%ymm7,%ymm15
 65b:	c5 3d fe f2          	vpaddd %ymm2,%ymm8,%ymm14
 65f:	c5 7d 7f 9c 24 88 00 	vmovdqa %ymm11,0x88(%rsp)
 666:	00 00 
 668:	c5 fd fe c6          	vpaddd %ymm6,%ymm0,%ymm0
 66c:	c5 8d fe d4          	vpaddd %ymm4,%ymm14,%ymm2
 670:	c5 e1 db 5e 02       	vpand  0x2(%rsi),%xmm3,%xmm3
 675:	c5 7d 7f 44 24 28    	vmovdqa %ymm8,0x28(%rsp)
 67b:	c4 42 7d 33 e4       	vpmovzxwd %xmm12,%ymm12
 680:	c4 c1 7d fe c7       	vpaddd %ymm15,%ymm0,%ymm0
 685:	c5 35 fe c9          	vpaddd %ymm1,%ymm9,%ymm9
 689:	c4 c1 6d fe d4       	vpaddd %ymm12,%ymm2,%ymm2
 68e:	c5 fd 72 d0 02       	vpsrld $0x2,%ymm0,%ymm0
 693:	c5 15 fe e5          	vpaddd %ymm5,%ymm13,%ymm12
 697:	c5 bd fe cc          	vpaddd %ymm4,%ymm8,%ymm1
 69b:	c4 e2 7d 33 db       	vpmovzxwd %xmm3,%ymm3
 6a0:	c5 ad fe e5          	vpaddd %ymm5,%ymm10,%ymm4
 6a4:	c5 fd 7f 84 24 a8 00 	vmovdqa %ymm0,0xa8(%rsp)
 6ab:	00 00 
 6ad:	c4 c1 1d fe c2       	vpaddd %ymm10,%ymm12,%ymm0
 6b2:	c4 c1 0d 72 d6 01    	vpsrld $0x1,%ymm14,%ymm14
 6b8:	c4 41 35 fe cf       	vpaddd %ymm15,%ymm9,%ymm9
 6bd:	c5 dd 72 d4 01       	vpsrld $0x1,%ymm4,%ymm4
 6c2:	c5 fd fe c3          	vpaddd %ymm3,%ymm0,%ymm0
 6c6:	c5 7d 7f 74 24 08    	vmovdqa %ymm14,0x8(%rsp)
 6cc:	c5 7d 6f f5          	vmovdqa %ymm5,%ymm14
 6d0:	c5 fd 7f a4 24 08 01 	vmovdqa %ymm4,0x108(%rsp)
 6d7:	00 00 
 6d9:	c5 ed 72 d2 02       	vpsrld $0x2,%ymm2,%ymm2
 6de:	c5 f5 72 d1 01       	vpsrld $0x1,%ymm1,%ymm1
 6e3:	c5 fd 6f e7          	vmovdqa %ymm7,%ymm4
 6e7:	c5 fd 72 d0 02       	vpsrld $0x2,%ymm0,%ymm0
 6ec:	c4 c1 1d 72 d4 01    	vpsrld $0x1,%ymm12,%ymm12
 6f2:	c4 c1 05 72 d1 02    	vpsrld $0x2,%ymm9,%ymm15
 6f8:	e9 70 fa ff ff       	jmp    16d <candidate_block+0x16d>
