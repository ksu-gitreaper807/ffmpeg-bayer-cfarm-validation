
/job/outputs/bayer-gray/middle-ground/gcc12-packed.o:     file format elf64-x86-64


Disassembly of section .text:

0000000000000000 <candidate_block>:
   0:	49 ba ff 00 ff 00 ff 	movabs $0xff00ff00ff00ff,%r10
   7:	00 ff 00 
   a:	55                   	push   %rbp
   b:	48 89 f8             	mov    %rdi,%rax
   e:	48 89 d7             	mov    %rdx,%rdi
  11:	c4 c1 f9 6e da       	vmovq  %r10,%xmm3
  16:	48 8d 14 30          	lea    (%rax,%rsi,1),%rdx
  1a:	49 89 c1             	mov    %rax,%r9
  1d:	c5 e1 6c db          	vpunpcklqdq %xmm3,%xmm3,%xmm3
  21:	49 29 f1             	sub    %rsi,%r9
  24:	48 01 d6             	add    %rdx,%rsi
  27:	48 89 e5             	mov    %rsp,%rbp
  2a:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  2e:	48 81 ec 48 01 00 00 	sub    $0x148,%rsp
  35:	c5 e1 db 4a ff       	vpand  -0x1(%rdx),%xmm3,%xmm1
  3a:	c5 e1 db 46 01       	vpand  0x1(%rsi),%xmm3,%xmm0
  3f:	c5 61 db 16          	vpand  (%rsi),%xmm3,%xmm10
  43:	c5 61 db 68 02       	vpand  0x2(%rax),%xmm3,%xmm13
  48:	c4 e2 7d 33 d1       	vpmovzxwd %xmm1,%ymm2
  4d:	c5 61 db 42 01       	vpand  0x1(%rdx),%xmm3,%xmm8
  52:	c4 c1 61 db 61 01    	vpand  0x1(%r9),%xmm3,%xmm4
  58:	c5 e1 db 28          	vpand  (%rax),%xmm3,%xmm5
  5c:	c5 e1 db 72 02       	vpand  0x2(%rdx),%xmm3,%xmm6
  61:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
  66:	c5 fd 7f 54 24 a8    	vmovdqa %ymm2,-0x58(%rsp)
  6c:	c5 61 db 48 ff       	vpand  -0x1(%rax),%xmm3,%xmm9
  71:	c5 e1 db 78 01       	vpand  0x1(%rax),%xmm3,%xmm7
  76:	c4 42 7d 33 d2       	vpmovzxwd %xmm10,%ymm10
  7b:	c4 c1 61 db 09       	vpand  (%r9),%xmm3,%xmm1
  80:	c5 61 db 1a          	vpand  (%rdx),%xmm3,%xmm11
  84:	c4 42 7d 33 ed       	vpmovzxwd %xmm13,%ymm13
  89:	c4 42 7d 33 c0       	vpmovzxwd %xmm8,%ymm8
  8e:	c4 e2 7d 33 e4       	vpmovzxwd %xmm4,%ymm4
  93:	c4 e2 7d 33 ed       	vpmovzxwd %xmm5,%ymm5
  98:	c4 e2 7d 33 f6       	vpmovzxwd %xmm6,%ymm6
  9d:	c4 42 7d 33 c9       	vpmovzxwd %xmm9,%ymm9
  a2:	c4 e2 7d 33 ff       	vpmovzxwd %xmm7,%ymm7
  a7:	c4 e2 7d 33 c9       	vpmovzxwd %xmm1,%ymm1
  ac:	c4 42 7d 33 db       	vpmovzxwd %xmm11,%ymm11
  b1:	41 83 f8 01          	cmp    $0x1,%r8d
  b5:	0f 8e b5 04 00 00    	jle    570 <candidate_block+0x570>
  bb:	c5 2d fe 54 24 a8    	vpaddd -0x58(%rsp),%ymm10,%ymm10
  c1:	c5 dd fe e5          	vpaddd %ymm5,%ymm4,%ymm4
  c5:	c5 7d 6f fd          	vmovdqa %ymm5,%ymm15
  c9:	c5 7d 7f 5c 24 08    	vmovdqa %ymm11,0x8(%rsp)
  cf:	c5 bd fe ed          	vpaddd %ymm5,%ymm8,%ymm5
  d3:	c5 35 fe f7          	vpaddd %ymm7,%ymm9,%ymm14
  d7:	c4 41 61 db 49 02    	vpand  0x2(%r9),%xmm3,%xmm9
  dd:	c5 7d 7f 84 24 a8 00 	vmovdqa %ymm8,0xa8(%rsp)
  e4:	00 00 
  e6:	c4 c1 55 fe ea       	vpaddd %ymm10,%ymm5,%ymm5
  eb:	c5 e1 db 5e ff       	vpand  -0x1(%rsi),%xmm3,%xmm3
  f0:	c5 7d 7f 74 24 88    	vmovdqa %ymm14,-0x78(%rsp)
  f6:	c4 c1 4d fe f3       	vpaddd %ymm11,%ymm6,%ymm6
  fb:	c5 d5 72 d5 02       	vpsrld $0x2,%ymm5,%ymm5
 100:	c4 c1 75 fe d3       	vpaddd %ymm11,%ymm1,%ymm2
 105:	c4 42 7d 33 c9       	vpmovzxwd %xmm9,%ymm9
 10a:	c4 e2 7d 33 db       	vpmovzxwd %xmm3,%ymm3
 10f:	c5 cd fe c9          	vpaddd %ymm1,%ymm6,%ymm1
 113:	c4 41 15 fe e8       	vpaddd %ymm8,%ymm13,%ymm13
 118:	c5 fd 7f ac 24 88 00 	vmovdqa %ymm5,0x88(%rsp)
 11f:	00 00 
 121:	c5 fd fe 6c 24 88    	vpaddd -0x78(%rsp),%ymm0,%ymm5
 127:	c4 c1 75 fe c9       	vpaddd %ymm9,%ymm1,%ymm1
 12c:	c5 cd 72 d6 01       	vpsrld $0x1,%ymm6,%ymm6
 131:	c4 c1 5d fe e5       	vpaddd %ymm13,%ymm4,%ymm4
 136:	c5 fd fe c7          	vpaddd %ymm7,%ymm0,%ymm0
 13a:	c5 7d 6f e7          	vmovdqa %ymm7,%ymm12
 13e:	c5 fd 7f 74 24 28    	vmovdqa %ymm6,0x28(%rsp)
 144:	c5 ed 72 d2 01       	vpsrld $0x1,%ymm2,%ymm2
 149:	c4 c1 0d 72 d6 01    	vpsrld $0x1,%ymm14,%ymm14
 14f:	c5 d5 fe db          	vpaddd %ymm3,%ymm5,%ymm3
 153:	c5 e5 72 d3 02       	vpsrld $0x2,%ymm3,%ymm3
 158:	c5 f5 72 d1 02       	vpsrld $0x2,%ymm1,%ymm1
 15d:	c5 dd 72 d4 02       	vpsrld $0x2,%ymm4,%ymm4
 162:	c5 fd 72 d0 01       	vpsrld $0x1,%ymm0,%ymm0
 167:	c5 fd 7f 9c 24 08 01 	vmovdqa %ymm3,0x108(%rsp)
 16e:	00 00 
 170:	45 85 c0             	test   %r8d,%r8d
 173:	0f 94 c0             	sete   %al
 176:	41 83 f8 03          	cmp    $0x3,%r8d
 17a:	0f 94 c2             	sete   %dl
 17d:	08 d0                	or     %dl,%al
 17f:	74 0c                	je     18d <candidate_block+0x18d>
 181:	c5 fd 6f da          	vmovdqa %ymm2,%ymm3
 185:	c5 7d 7f f2          	vmovdqa %ymm14,%ymm2
 189:	c5 7d 6f f3          	vmovdqa %ymm3,%ymm14
 18d:	ba de 20 00 00       	mov    $0x20de,%edx
 192:	c5 f9 6e da          	vmovd  %edx,%xmm3
 196:	ba 88 0c 00 00       	mov    $0xc88,%edx
 19b:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 1a0:	c4 e2 6d 40 d3       	vpmulld %ymm3,%ymm2,%ymm2
 1a5:	c5 f9 6e da          	vmovd  %edx,%xmm3
 1a9:	ba 87 40 00 00       	mov    $0x4087,%edx
 1ae:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 1b3:	c4 62 0d 40 f3       	vpmulld %ymm3,%ymm14,%ymm14
 1b8:	c5 f9 6e da          	vmovd  %edx,%xmm3
 1bc:	ba 00 01 08 00       	mov    $0x80100,%edx
 1c1:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 1c6:	c4 62 05 40 fb       	vpmulld %ymm3,%ymm15,%ymm15
 1cb:	c5 f9 6e da          	vmovd  %edx,%xmm3
 1cf:	ba ff 7f 00 00       	mov    $0x7fff,%edx
 1d4:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 1d9:	c4 c1 6d fe d6       	vpaddd %ymm14,%ymm2,%ymm2
 1de:	c5 05 fe fb          	vpaddd %ymm3,%ymm15,%ymm15
 1e2:	c4 c1 6d fe d7       	vpaddd %ymm15,%ymm2,%ymm2
 1e7:	c5 ed 72 d2 09       	vpsrld $0x9,%ymm2,%ymm2
 1ec:	c5 ed fe da          	vpaddd %ymm2,%ymm2,%ymm3
 1f0:	c5 f9 6e d2          	vmovd  %edx,%xmm2
 1f4:	ba 86 4a 00 00       	mov    $0x4a86,%edx
 1f9:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 1fe:	c4 e2 65 39 da       	vpminsd %ymm2,%ymm3,%ymm3
 203:	c5 f9 6e d2          	vmovd  %edx,%xmm2
 207:	ba 00 9f ab fd       	mov    $0xfdab9f00,%edx
 20c:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 211:	c4 e2 65 40 da       	vpmulld %ymm2,%ymm3,%ymm3
 216:	c5 f9 6e d2          	vmovd  %edx,%xmm2
 21a:	ba 40 00 00 00       	mov    $0x40,%edx
 21f:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 224:	c5 e5 fe da          	vpaddd %ymm2,%ymm3,%ymm3
 228:	c5 f9 6e d2          	vmovd  %edx,%xmm2
 22c:	ba ff 00 00 00       	mov    $0xff,%edx
 231:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 236:	c5 e5 72 e3 0e       	vpsrad $0xe,%ymm3,%ymm3
 23b:	c5 e5 fe da          	vpaddd %ymm2,%ymm3,%ymm3
 23f:	c5 f9 6e d2          	vmovd  %edx,%xmm2
 243:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 248:	c5 e5 72 e3 07       	vpsrad $0x7,%ymm3,%ymm3
 24d:	c4 e2 65 39 da       	vpminsd %ymm2,%ymm3,%ymm3
 252:	c5 e9 ef d2          	vpxor  %xmm2,%xmm2,%xmm2
 256:	c4 e2 6d 3d d3       	vpmaxsd %ymm3,%ymm2,%ymm2
 25b:	84 c0                	test   %al,%al
 25d:	74 0c                	je     26b <candidate_block+0x26b>
 25f:	c5 fd 6f d9          	vmovdqa %ymm1,%ymm3
 263:	c5 7d 7f e1          	vmovdqa %ymm12,%ymm1
 267:	c5 7d 6f e3          	vmovdqa %ymm3,%ymm12
 26b:	ba de 20 00 00       	mov    $0x20de,%edx
 270:	c5 fd 6f 6c 24 08    	vmovdqa 0x8(%rsp),%ymm5
 276:	c5 f9 6e da          	vmovd  %edx,%xmm3
 27a:	ba 88 0c 00 00       	mov    $0xc88,%edx
 27f:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 284:	c4 e2 75 40 cb       	vpmulld %ymm3,%ymm1,%ymm1
 289:	c5 f9 6e da          	vmovd  %edx,%xmm3
 28d:	ba 87 40 00 00       	mov    $0x4087,%edx
 292:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 297:	c4 62 1d 40 e3       	vpmulld %ymm3,%ymm12,%ymm12
 29c:	c5 f9 6e da          	vmovd  %edx,%xmm3
 2a0:	ba 00 01 08 00       	mov    $0x80100,%edx
 2a5:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 2aa:	c4 e2 5d 40 e3       	vpmulld %ymm3,%ymm4,%ymm4
 2af:	c5 f9 6e da          	vmovd  %edx,%xmm3
 2b3:	ba ff 7f 00 00       	mov    $0x7fff,%edx
 2b8:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 2bd:	c4 c1 75 fe cc       	vpaddd %ymm12,%ymm1,%ymm1
 2c2:	c5 dd fe e3          	vpaddd %ymm3,%ymm4,%ymm4
 2c6:	c5 f9 6e da          	vmovd  %edx,%xmm3
 2ca:	ba 86 4a 00 00       	mov    $0x4a86,%edx
 2cf:	c5 f5 fe cc          	vpaddd %ymm4,%ymm1,%ymm1
 2d3:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 2d8:	c5 fd 6f a4 24 88 00 	vmovdqa 0x88(%rsp),%ymm4
 2df:	00 00 
 2e1:	c5 f5 72 d1 09       	vpsrld $0x9,%ymm1,%ymm1
 2e6:	c5 f5 fe c9          	vpaddd %ymm1,%ymm1,%ymm1
 2ea:	c4 e2 75 39 cb       	vpminsd %ymm3,%ymm1,%ymm1
 2ef:	c5 f9 6e da          	vmovd  %edx,%xmm3
 2f3:	ba 00 9f ab fd       	mov    $0xfdab9f00,%edx
 2f8:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 2fd:	c4 e2 75 40 cb       	vpmulld %ymm3,%ymm1,%ymm1
 302:	c5 f9 6e da          	vmovd  %edx,%xmm3
 306:	ba 40 00 00 00       	mov    $0x40,%edx
 30b:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 310:	c5 f5 fe cb          	vpaddd %ymm3,%ymm1,%ymm1
 314:	c5 f9 6e da          	vmovd  %edx,%xmm3
 318:	ba ff 00 00 00       	mov    $0xff,%edx
 31d:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 322:	c5 f5 72 e1 0e       	vpsrad $0xe,%ymm1,%ymm1
 327:	c5 f5 fe cb          	vpaddd %ymm3,%ymm1,%ymm1
 32b:	c5 f9 6e da          	vmovd  %edx,%xmm3
 32f:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 334:	c5 f5 72 e1 07       	vpsrad $0x7,%ymm1,%ymm1
 339:	c4 e2 75 39 cb       	vpminsd %ymm3,%ymm1,%ymm1
 33e:	c5 e1 ef db          	vpxor  %xmm3,%xmm3,%xmm3
 342:	c4 e2 65 3d c9       	vpmaxsd %ymm1,%ymm3,%ymm1
 347:	c4 e3 7d 39 d3 01    	vextracti128 $0x1,%ymm2,%xmm3
 34d:	c4 e2 69 2b d3       	vpackusdw %xmm3,%xmm2,%xmm2
 352:	c4 e3 7d 39 cb 01    	vextracti128 $0x1,%ymm1,%xmm3
 358:	c4 e2 71 2b cb       	vpackusdw %xmm3,%xmm1,%xmm1
 35d:	c5 fd 6f 5c 24 28    	vmovdqa 0x28(%rsp),%ymm3
 363:	c5 e9 67 d1          	vpackuswb %xmm1,%xmm2,%xmm2
 367:	c5 f1 73 da 08       	vpsrldq $0x8,%xmm2,%xmm1
 36c:	c5 e9 60 d1          	vpunpcklbw %xmm1,%xmm2,%xmm2
 370:	c5 fd 6f 8c 24 08 01 	vmovdqa 0x108(%rsp),%ymm1
 377:	00 00 
 379:	c5 fa 7f 17          	vmovdqu %xmm2,(%rdi)
 37d:	c5 fd 6f 94 24 a8 00 	vmovdqa 0xa8(%rsp),%ymm2
 384:	00 00 
 386:	84 c0                	test   %al,%al
 388:	74 0c                	je     396 <candidate_block+0x396>
 38a:	c5 fd 6f f5          	vmovdqa %ymm5,%ymm6
 38e:	c5 fd 6f e9          	vmovdqa %ymm1,%ymm5
 392:	c5 fd 6f ce          	vmovdqa %ymm6,%ymm1
 396:	ba 88 0c 00 00       	mov    $0xc88,%edx
 39b:	c5 f9 6e f2          	vmovd  %edx,%xmm6
 39f:	ba de 20 00 00       	mov    $0x20de,%edx
 3a4:	c4 e2 7d 58 f6       	vpbroadcastd %xmm6,%ymm6
 3a9:	c4 e2 75 40 ce       	vpmulld %ymm6,%ymm1,%ymm1
 3ae:	c5 f9 6e f2          	vmovd  %edx,%xmm6
 3b2:	ba 87 40 00 00       	mov    $0x4087,%edx
 3b7:	c4 e2 7d 58 f6       	vpbroadcastd %xmm6,%ymm6
 3bc:	c4 e2 55 40 ee       	vpmulld %ymm6,%ymm5,%ymm5
 3c1:	c5 f5 fe cd          	vpaddd %ymm5,%ymm1,%ymm1
 3c5:	c5 f9 6e ea          	vmovd  %edx,%xmm5
 3c9:	ba 00 01 08 00       	mov    $0x80100,%edx
 3ce:	c4 e2 7d 58 ed       	vpbroadcastd %xmm5,%ymm5
 3d3:	c4 e2 5d 40 e5       	vpmulld %ymm5,%ymm4,%ymm4
 3d8:	c5 f9 6e ea          	vmovd  %edx,%xmm5
 3dc:	ba ff 7f 00 00       	mov    $0x7fff,%edx
 3e1:	c4 e2 7d 58 ed       	vpbroadcastd %xmm5,%ymm5
 3e6:	c5 dd fe e5          	vpaddd %ymm5,%ymm4,%ymm4
 3ea:	c5 f5 fe cc          	vpaddd %ymm4,%ymm1,%ymm1
 3ee:	c5 f9 6e e2          	vmovd  %edx,%xmm4
 3f2:	ba 86 4a 00 00       	mov    $0x4a86,%edx
 3f7:	c5 f5 72 d1 09       	vpsrld $0x9,%ymm1,%ymm1
 3fc:	c4 e2 7d 58 e4       	vpbroadcastd %xmm4,%ymm4
 401:	c5 f5 fe c9          	vpaddd %ymm1,%ymm1,%ymm1
 405:	c4 e2 75 39 cc       	vpminsd %ymm4,%ymm1,%ymm1
 40a:	c5 f9 6e e2          	vmovd  %edx,%xmm4
 40e:	ba 00 9f ab fd       	mov    $0xfdab9f00,%edx
 413:	c4 e2 7d 58 e4       	vpbroadcastd %xmm4,%ymm4
 418:	c4 e2 75 40 cc       	vpmulld %ymm4,%ymm1,%ymm1
 41d:	c5 f9 6e e2          	vmovd  %edx,%xmm4
 421:	ba 40 00 00 00       	mov    $0x40,%edx
 426:	c4 e2 7d 58 e4       	vpbroadcastd %xmm4,%ymm4
 42b:	c5 f5 fe cc          	vpaddd %ymm4,%ymm1,%ymm1
 42f:	c5 f9 6e e2          	vmovd  %edx,%xmm4
 433:	ba ff 00 00 00       	mov    $0xff,%edx
 438:	c4 e2 7d 58 e4       	vpbroadcastd %xmm4,%ymm4
 43d:	c5 f5 72 e1 0e       	vpsrad $0xe,%ymm1,%ymm1
 442:	c5 f5 fe cc          	vpaddd %ymm4,%ymm1,%ymm1
 446:	c5 f9 6e e2          	vmovd  %edx,%xmm4
 44a:	c4 e2 7d 58 e4       	vpbroadcastd %xmm4,%ymm4
 44f:	c5 f5 72 e1 07       	vpsrad $0x7,%ymm1,%ymm1
 454:	c4 e2 75 39 cc       	vpminsd %ymm4,%ymm1,%ymm1
 459:	c5 d9 ef e4          	vpxor  %xmm4,%xmm4,%xmm4
 45d:	c4 e2 5d 3d c9       	vpmaxsd %ymm1,%ymm4,%ymm1
 462:	84 c0                	test   %al,%al
 464:	74 0c                	je     472 <candidate_block+0x472>
 466:	c5 fd 6f e3          	vmovdqa %ymm3,%ymm4
 46a:	c5 fd 6f d8          	vmovdqa %ymm0,%ymm3
 46e:	c5 fd 6f c4          	vmovdqa %ymm4,%ymm0
 472:	b8 88 0c 00 00       	mov    $0xc88,%eax
 477:	c5 f9 6e e0          	vmovd  %eax,%xmm4
 47b:	b8 de 20 00 00       	mov    $0x20de,%eax
 480:	c4 e2 7d 58 e4       	vpbroadcastd %xmm4,%ymm4
 485:	c4 e2 7d 40 c4       	vpmulld %ymm4,%ymm0,%ymm0
 48a:	c5 f9 6e e0          	vmovd  %eax,%xmm4
 48e:	b8 87 40 00 00       	mov    $0x4087,%eax
 493:	c4 e2 7d 58 e4       	vpbroadcastd %xmm4,%ymm4
 498:	c4 e2 65 40 dc       	vpmulld %ymm4,%ymm3,%ymm3
 49d:	c5 fd fe c3          	vpaddd %ymm3,%ymm0,%ymm0
 4a1:	c5 f9 6e d8          	vmovd  %eax,%xmm3
 4a5:	b8 00 01 08 00       	mov    $0x80100,%eax
 4aa:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 4af:	c4 e2 6d 40 d3       	vpmulld %ymm3,%ymm2,%ymm2
 4b4:	c5 f9 6e d8          	vmovd  %eax,%xmm3
 4b8:	b8 ff 7f 00 00       	mov    $0x7fff,%eax
 4bd:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 4c2:	c5 ed fe d3          	vpaddd %ymm3,%ymm2,%ymm2
 4c6:	c4 e3 7d 39 cb 01    	vextracti128 $0x1,%ymm1,%xmm3
 4cc:	c5 fd fe c2          	vpaddd %ymm2,%ymm0,%ymm0
 4d0:	c5 f9 6e d0          	vmovd  %eax,%xmm2
 4d4:	b8 86 4a 00 00       	mov    $0x4a86,%eax
 4d9:	c5 fd 72 d0 09       	vpsrld $0x9,%ymm0,%ymm0
 4de:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 4e3:	c5 fd fe c0          	vpaddd %ymm0,%ymm0,%ymm0
 4e7:	c4 e2 7d 39 c2       	vpminsd %ymm2,%ymm0,%ymm0
 4ec:	c5 f9 6e d0          	vmovd  %eax,%xmm2
 4f0:	b8 00 9f ab fd       	mov    $0xfdab9f00,%eax
 4f5:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 4fa:	c4 e2 7d 40 c2       	vpmulld %ymm2,%ymm0,%ymm0
 4ff:	c5 f9 6e d0          	vmovd  %eax,%xmm2
 503:	b8 40 00 00 00       	mov    $0x40,%eax
 508:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 50d:	c5 fd fe c2          	vpaddd %ymm2,%ymm0,%ymm0
 511:	c5 f9 6e d0          	vmovd  %eax,%xmm2
 515:	b8 ff 00 00 00       	mov    $0xff,%eax
 51a:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 51f:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 524:	c5 fd fe c2          	vpaddd %ymm2,%ymm0,%ymm0
 528:	c5 f9 6e d0          	vmovd  %eax,%xmm2
 52c:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 531:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 536:	c4 e2 7d 39 c2       	vpminsd %ymm2,%ymm0,%ymm0
 53b:	c5 e9 ef d2          	vpxor  %xmm2,%xmm2,%xmm2
 53f:	c4 e2 6d 3d d0       	vpmaxsd %ymm0,%ymm2,%ymm2
 544:	c4 e2 71 2b c3       	vpackusdw %xmm3,%xmm1,%xmm0
 549:	c4 e3 7d 39 d1 01    	vextracti128 $0x1,%ymm2,%xmm1
 54f:	c4 e2 69 2b d1       	vpackusdw %xmm1,%xmm2,%xmm2
 554:	c5 f9 67 c2          	vpackuswb %xmm2,%xmm0,%xmm0
 558:	c5 f1 73 d8 08       	vpsrldq $0x8,%xmm0,%xmm1
 55d:	c5 f9 60 c1          	vpunpcklbw %xmm1,%xmm0,%xmm0
 561:	c5 fa 7f 04 0f       	vmovdqu %xmm0,(%rdi,%rcx,1)
 566:	c5 f8 77             	vzeroupper
 569:	c9                   	leave
 56a:	c3                   	ret
 56b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
 570:	c4 41 61 db 61 ff    	vpand  -0x1(%r9),%xmm3,%xmm12
 576:	c5 3d fe f2          	vpaddd %ymm2,%ymm8,%ymm14
 57a:	c5 e1 db 5e 02       	vpand  0x2(%rsi),%xmm3,%xmm3
 57f:	c5 7d 7f 9c 24 88 00 	vmovdqa %ymm11,0x88(%rsp)
 586:	00 00 
 588:	c5 8d fe d4          	vpaddd %ymm4,%ymm14,%ymm2
 58c:	c4 41 45 fe fb       	vpaddd %ymm11,%ymm7,%ymm15
 591:	c4 c1 0d 72 d6 01    	vpsrld $0x1,%ymm14,%ymm14
 597:	c5 7d 7f 44 24 28    	vmovdqa %ymm8,0x28(%rsp)
 59d:	c4 42 7d 33 e4       	vpmovzxwd %xmm12,%ymm12
 5a2:	c5 fd fe f6          	vpaddd %ymm6,%ymm0,%ymm6
 5a6:	c5 35 fe c9          	vpaddd %ymm1,%ymm9,%ymm9
 5aa:	c5 7d 7f 74 24 08    	vmovdqa %ymm14,0x8(%rsp)
 5b0:	c4 c1 6d fe d4       	vpaddd %ymm12,%ymm2,%ymm2
 5b5:	c5 15 fe e5          	vpaddd %ymm5,%ymm13,%ymm12
 5b9:	c4 e2 7d 33 db       	vpmovzxwd %xmm3,%ymm3
 5be:	c5 bd fe cc          	vpaddd %ymm4,%ymm8,%ymm1
 5c2:	c4 c1 4d fe f7       	vpaddd %ymm15,%ymm6,%ymm6
 5c7:	c5 ed 72 d2 02       	vpsrld $0x2,%ymm2,%ymm2
 5cc:	c4 c1 1d fe c2       	vpaddd %ymm10,%ymm12,%ymm0
 5d1:	c5 ad fe e5          	vpaddd %ymm5,%ymm10,%ymm4
 5d5:	c5 cd 72 d6 02       	vpsrld $0x2,%ymm6,%ymm6
 5da:	c5 dd 72 d4 01       	vpsrld $0x1,%ymm4,%ymm4
 5df:	c4 41 35 fe cf       	vpaddd %ymm15,%ymm9,%ymm9
 5e4:	c5 fd fe c3          	vpaddd %ymm3,%ymm0,%ymm0
 5e8:	c5 fd 7f b4 24 a8 00 	vmovdqa %ymm6,0xa8(%rsp)
 5ef:	00 00 
 5f1:	c5 f5 72 d1 01       	vpsrld $0x1,%ymm1,%ymm1
 5f6:	c5 fd 72 d0 02       	vpsrld $0x2,%ymm0,%ymm0
 5fb:	c5 7d 6f f5          	vmovdqa %ymm5,%ymm14
 5ff:	c5 fd 7f a4 24 08 01 	vmovdqa %ymm4,0x108(%rsp)
 606:	00 00 
 608:	c4 c1 1d 72 d4 01    	vpsrld $0x1,%ymm12,%ymm12
 60e:	c4 c1 05 72 d1 02    	vpsrld $0x2,%ymm9,%ymm15
 614:	c5 fd 6f e7          	vmovdqa %ymm7,%ymm4
 618:	e9 53 fb ff ff       	jmp    170 <candidate_block+0x170>
