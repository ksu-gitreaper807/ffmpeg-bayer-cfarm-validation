
/job/outputs/bayer-gray/middle-ground/gcc12-unroll.o:     file format elf64-x86-64


Disassembly of section .text:

0000000000000000 <candidate_block>:
   0:	49 ba ff 00 ff 00 ff 	movabs $0xff00ff00ff00ff,%r10
   7:	00 ff 00 
   a:	48 89 f8             	mov    %rdi,%rax
   d:	48 89 d7             	mov    %rdx,%rdi
  10:	49 89 c1             	mov    %rax,%r9
  13:	48 8d 14 30          	lea    (%rax,%rsi,1),%rdx
  17:	c4 c1 f9 6e c2       	vmovq  %r10,%xmm0
  1c:	49 29 f1             	sub    %rsi,%r9
  1f:	48 01 d6             	add    %rdx,%rsi
  22:	c5 f9 6c c0          	vpunpcklqdq %xmm0,%xmm0,%xmm0
  26:	c5 f9 db 4e 01       	vpand  0x1(%rsi),%xmm0,%xmm1
  2b:	c5 79 db 3e          	vpand  (%rsi),%xmm0,%xmm15
  2f:	c5 79 db 6a ff       	vpand  -0x1(%rdx),%xmm0,%xmm13
  34:	c5 79 db 50 02       	vpand  0x2(%rax),%xmm0,%xmm10
  39:	c5 79 db 4a 01       	vpand  0x1(%rdx),%xmm0,%xmm9
  3e:	c4 c1 79 db 59 01    	vpand  0x1(%r9),%xmm0,%xmm3
  44:	c4 e2 7d 33 c9       	vpmovzxwd %xmm1,%ymm1
  49:	c5 79 db 00          	vpand  (%rax),%xmm0,%xmm8
  4d:	c5 f9 db 6a 02       	vpand  0x2(%rdx),%xmm0,%xmm5
  52:	c4 42 7d 33 ff       	vpmovzxwd %xmm15,%ymm15
  57:	c5 f9 db 50 ff       	vpand  -0x1(%rax),%xmm0,%xmm2
  5c:	c5 f9 db 70 01       	vpand  0x1(%rax),%xmm0,%xmm6
  61:	c4 42 7d 33 ed       	vpmovzxwd %xmm13,%ymm13
  66:	c4 c1 79 db 21       	vpand  (%r9),%xmm0,%xmm4
  6b:	c5 f9 db 3a          	vpand  (%rdx),%xmm0,%xmm7
  6f:	c4 42 7d 33 d2       	vpmovzxwd %xmm10,%ymm10
  74:	c4 42 7d 33 c9       	vpmovzxwd %xmm9,%ymm9
  79:	c4 e2 7d 33 db       	vpmovzxwd %xmm3,%ymm3
  7e:	c4 42 7d 33 c0       	vpmovzxwd %xmm8,%ymm8
  83:	c4 e2 7d 33 ed       	vpmovzxwd %xmm5,%ymm5
  88:	c4 62 7d 33 da       	vpmovzxwd %xmm2,%ymm11
  8d:	c4 e2 7d 33 f6       	vpmovzxwd %xmm6,%ymm6
  92:	c4 e2 7d 33 e4       	vpmovzxwd %xmm4,%ymm4
  97:	c4 e2 7d 33 ff       	vpmovzxwd %xmm7,%ymm7
  9c:	41 83 f8 01          	cmp    $0x1,%r8d
  a0:	0f 8e 62 04 00 00    	jle    508 <candidate_block+0x508>
  a6:	c4 41 2d fe d1       	vpaddd %ymm9,%ymm10,%ymm10
  ab:	c4 c1 65 fe d8       	vpaddd %ymm8,%ymm3,%ymm3
  b0:	c5 a5 fe d6          	vpaddd %ymm6,%ymm11,%ymm2
  b4:	c4 c1 65 fe da       	vpaddd %ymm10,%ymm3,%ymm3
  b9:	c4 41 79 db 59 02    	vpand  0x2(%r9),%xmm0,%xmm11
  bf:	c4 41 35 fe d0       	vpaddd %ymm8,%ymm9,%ymm10
  c4:	c4 41 05 fe fd       	vpaddd %ymm13,%ymm15,%ymm15
  c9:	c5 e5 72 d3 02       	vpsrld $0x2,%ymm3,%ymm3
  ce:	c4 41 2d fe ef       	vpaddd %ymm15,%ymm10,%ymm13
  d3:	c5 d5 fe ef          	vpaddd %ymm7,%ymm5,%ymm5
  d7:	c5 79 db 56 ff       	vpand  -0x1(%rsi),%xmm0,%xmm10
  dc:	c5 5d fe e7          	vpaddd %ymm7,%ymm4,%ymm12
  e0:	c4 42 7d 33 db       	vpmovzxwd %xmm11,%ymm11
  e5:	c5 d5 fe e4          	vpaddd %ymm4,%ymm5,%ymm4
  e9:	c4 c1 5d fe e3       	vpaddd %ymm11,%ymm4,%ymm4
  ee:	c4 42 7d 33 d2       	vpmovzxwd %xmm10,%ymm10
  f3:	c5 6d fe d9          	vpaddd %ymm1,%ymm2,%ymm11
  f7:	c4 41 25 fe da       	vpaddd %ymm10,%ymm11,%ymm11
  fc:	c5 f5 fe ce          	vpaddd %ymm6,%ymm1,%ymm1
 100:	c4 c1 1d 72 d4 01    	vpsrld $0x1,%ymm12,%ymm12
 106:	c5 dd 72 d4 02       	vpsrld $0x2,%ymm4,%ymm4
 10b:	c4 c1 25 72 d3 02    	vpsrld $0x2,%ymm11,%ymm11
 111:	c5 f5 72 d1 01       	vpsrld $0x1,%ymm1,%ymm1
 116:	c4 c1 7d 72 d5 02    	vpsrld $0x2,%ymm13,%ymm0
 11c:	c5 d5 72 d5 01       	vpsrld $0x1,%ymm5,%ymm5
 121:	c5 85 72 d2 01       	vpsrld $0x1,%ymm2,%ymm15
 126:	45 85 c0             	test   %r8d,%r8d
 129:	c4 41 7d 6f d4       	vmovdqa %ymm12,%ymm10
 12e:	0f 94 c2             	sete   %dl
 131:	41 83 f8 03          	cmp    $0x3,%r8d
 135:	0f 94 c0             	sete   %al
 138:	08 c2                	or     %al,%dl
 13a:	74 0a                	je     146 <candidate_block+0x146>
 13c:	c4 41 7d 6f d7       	vmovdqa %ymm15,%ymm10
 141:	c4 41 7d 6f fc       	vmovdqa %ymm12,%ymm15
 146:	b8 88 0c 00 00       	mov    $0xc88,%eax
 14b:	c5 f9 6e d0          	vmovd  %eax,%xmm2
 14f:	b8 de 20 00 00       	mov    $0x20de,%eax
 154:	c5 79 6e e0          	vmovd  %eax,%xmm12
 158:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 15d:	b8 87 40 00 00       	mov    $0x4087,%eax
 162:	c4 42 7d 58 e4       	vpbroadcastd %xmm12,%ymm12
 167:	c4 e2 05 40 d2       	vpmulld %ymm2,%ymm15,%ymm2
 16c:	c4 42 2d 40 d4       	vpmulld %ymm12,%ymm10,%ymm10
 171:	c4 c1 6d fe d2       	vpaddd %ymm10,%ymm2,%ymm2
 176:	c5 79 6e d0          	vmovd  %eax,%xmm10
 17a:	b8 00 01 08 00       	mov    $0x80100,%eax
 17f:	c4 42 7d 58 d2       	vpbroadcastd %xmm10,%ymm10
 184:	c4 42 3d 40 c2       	vpmulld %ymm10,%ymm8,%ymm8
 189:	c5 79 6e d0          	vmovd  %eax,%xmm10
 18d:	b8 ff 7f 00 00       	mov    $0x7fff,%eax
 192:	c4 42 7d 58 d2       	vpbroadcastd %xmm10,%ymm10
 197:	c4 41 3d fe c2       	vpaddd %ymm10,%ymm8,%ymm8
 19c:	c5 7d 6f d4          	vmovdqa %ymm4,%ymm10
 1a0:	c4 c1 6d fe d0       	vpaddd %ymm8,%ymm2,%ymm2
 1a5:	c5 79 6e c0          	vmovd  %eax,%xmm8
 1a9:	b8 86 4a 00 00       	mov    $0x4a86,%eax
 1ae:	c5 ed 72 d2 09       	vpsrld $0x9,%ymm2,%ymm2
 1b3:	c4 42 7d 58 c0       	vpbroadcastd %xmm8,%ymm8
 1b8:	c5 ed fe d2          	vpaddd %ymm2,%ymm2,%ymm2
 1bc:	c4 c2 6d 39 d0       	vpminsd %ymm8,%ymm2,%ymm2
 1c1:	c5 79 6e c0          	vmovd  %eax,%xmm8
 1c5:	b8 00 9f ab fd       	mov    $0xfdab9f00,%eax
 1ca:	c4 42 7d 58 c0       	vpbroadcastd %xmm8,%ymm8
 1cf:	c4 c2 6d 40 d0       	vpmulld %ymm8,%ymm2,%ymm2
 1d4:	c5 79 6e c0          	vmovd  %eax,%xmm8
 1d8:	b8 40 00 00 00       	mov    $0x40,%eax
 1dd:	c4 42 7d 58 c0       	vpbroadcastd %xmm8,%ymm8
 1e2:	c4 c1 6d fe d0       	vpaddd %ymm8,%ymm2,%ymm2
 1e7:	c5 79 6e c0          	vmovd  %eax,%xmm8
 1eb:	b8 ff 00 00 00       	mov    $0xff,%eax
 1f0:	c4 42 7d 58 c0       	vpbroadcastd %xmm8,%ymm8
 1f5:	c5 ed 72 e2 0e       	vpsrad $0xe,%ymm2,%ymm2
 1fa:	c4 c1 6d fe d0       	vpaddd %ymm8,%ymm2,%ymm2
 1ff:	c5 79 6e c0          	vmovd  %eax,%xmm8
 203:	c4 42 7d 58 c0       	vpbroadcastd %xmm8,%ymm8
 208:	c5 ed 72 e2 07       	vpsrad $0x7,%ymm2,%ymm2
 20d:	c4 c2 6d 39 d0       	vpminsd %ymm8,%ymm2,%ymm2
 212:	c4 41 39 ef c0       	vpxor  %xmm8,%xmm8,%xmm8
 217:	c4 62 3d 3d c2       	vpmaxsd %ymm2,%ymm8,%ymm8
 21c:	84 d2                	test   %dl,%dl
 21e:	74 08                	je     228 <candidate_block+0x228>
 220:	c5 7d 6f d6          	vmovdqa %ymm6,%ymm10
 224:	c5 fd 6f f4          	vmovdqa %ymm4,%ymm6
 228:	b8 88 0c 00 00       	mov    $0xc88,%eax
 22d:	c5 f9 6e d0          	vmovd  %eax,%xmm2
 231:	b8 de 20 00 00       	mov    $0x20de,%eax
 236:	c5 f9 6e e0          	vmovd  %eax,%xmm4
 23a:	b8 87 40 00 00       	mov    $0x4087,%eax
 23f:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 244:	c4 e2 7d 58 e4       	vpbroadcastd %xmm4,%ymm4
 249:	c4 e2 4d 40 d2       	vpmulld %ymm2,%ymm6,%ymm2
 24e:	c4 62 2d 40 d4       	vpmulld %ymm4,%ymm10,%ymm10
 253:	c5 f9 6e e0          	vmovd  %eax,%xmm4
 257:	b8 00 01 08 00       	mov    $0x80100,%eax
 25c:	c4 e2 7d 58 e4       	vpbroadcastd %xmm4,%ymm4
 261:	c4 e2 65 40 dc       	vpmulld %ymm4,%ymm3,%ymm3
 266:	c5 f9 6e e0          	vmovd  %eax,%xmm4
 26a:	b8 ff 7f 00 00       	mov    $0x7fff,%eax
 26f:	c4 e2 7d 58 e4       	vpbroadcastd %xmm4,%ymm4
 274:	c4 c1 6d fe d2       	vpaddd %ymm10,%ymm2,%ymm2
 279:	c5 e5 fe dc          	vpaddd %ymm4,%ymm3,%ymm3
 27d:	c5 ed fe d3          	vpaddd %ymm3,%ymm2,%ymm2
 281:	c5 f9 6e d8          	vmovd  %eax,%xmm3
 285:	b8 86 4a 00 00       	mov    $0x4a86,%eax
 28a:	c5 ed 72 d2 09       	vpsrld $0x9,%ymm2,%ymm2
 28f:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 294:	c5 ed fe d2          	vpaddd %ymm2,%ymm2,%ymm2
 298:	c4 e2 6d 39 d3       	vpminsd %ymm3,%ymm2,%ymm2
 29d:	c5 f9 6e d8          	vmovd  %eax,%xmm3
 2a1:	b8 00 9f ab fd       	mov    $0xfdab9f00,%eax
 2a6:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 2ab:	c4 e2 6d 40 d3       	vpmulld %ymm3,%ymm2,%ymm2
 2b0:	c5 f9 6e d8          	vmovd  %eax,%xmm3
 2b4:	b8 40 00 00 00       	mov    $0x40,%eax
 2b9:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 2be:	c5 ed fe d3          	vpaddd %ymm3,%ymm2,%ymm2
 2c2:	c5 f9 6e d8          	vmovd  %eax,%xmm3
 2c6:	b8 ff 00 00 00       	mov    $0xff,%eax
 2cb:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 2d0:	c5 ed 72 e2 0e       	vpsrad $0xe,%ymm2,%ymm2
 2d5:	c5 ed fe d3          	vpaddd %ymm3,%ymm2,%ymm2
 2d9:	c5 f9 6e d8          	vmovd  %eax,%xmm3
 2dd:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 2e2:	c5 ed 72 e2 07       	vpsrad $0x7,%ymm2,%ymm2
 2e7:	c4 e2 6d 39 d3       	vpminsd %ymm3,%ymm2,%ymm2
 2ec:	c5 e1 ef db          	vpxor  %xmm3,%xmm3,%xmm3
 2f0:	c4 e2 65 3d d2       	vpmaxsd %ymm2,%ymm3,%ymm2
 2f5:	c4 63 7d 39 c3 01    	vextracti128 $0x1,%ymm8,%xmm3
 2fb:	c4 62 39 2b c3       	vpackusdw %xmm3,%xmm8,%xmm8
 300:	c4 e3 7d 39 d3 01    	vextracti128 $0x1,%ymm2,%xmm3
 306:	c4 e2 69 2b d3       	vpackusdw %xmm3,%xmm2,%xmm2
 30b:	c5 39 67 c2          	vpackuswb %xmm2,%xmm8,%xmm8
 30f:	c4 c1 69 73 d8 08    	vpsrldq $0x8,%xmm8,%xmm2
 315:	c5 39 60 c2          	vpunpcklbw %xmm2,%xmm8,%xmm8
 319:	c5 7d 7f da          	vmovdqa %ymm11,%ymm2
 31d:	c5 7a 7f 07          	vmovdqu %xmm8,(%rdi)
 321:	84 d2                	test   %dl,%dl
 323:	74 08                	je     32d <candidate_block+0x32d>
 325:	c5 fd 6f d7          	vmovdqa %ymm7,%ymm2
 329:	c5 7d 7f df          	vmovdqa %ymm11,%ymm7
 32d:	b8 88 0c 00 00       	mov    $0xc88,%eax
 332:	c5 f9 6e d8          	vmovd  %eax,%xmm3
 336:	b8 de 20 00 00       	mov    $0x20de,%eax
 33b:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 340:	c4 e2 6d 40 d3       	vpmulld %ymm3,%ymm2,%ymm2
 345:	c5 f9 6e d8          	vmovd  %eax,%xmm3
 349:	b8 87 40 00 00       	mov    $0x4087,%eax
 34e:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 353:	c4 e2 45 40 db       	vpmulld %ymm3,%ymm7,%ymm3
 358:	c5 ed fe d3          	vpaddd %ymm3,%ymm2,%ymm2
 35c:	c5 f9 6e d8          	vmovd  %eax,%xmm3
 360:	b8 00 01 08 00       	mov    $0x80100,%eax
 365:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 36a:	c4 e2 7d 40 c3       	vpmulld %ymm3,%ymm0,%ymm0
 36f:	c5 f9 6e d8          	vmovd  %eax,%xmm3
 373:	b8 ff 7f 00 00       	mov    $0x7fff,%eax
 378:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 37d:	c5 fd fe c3          	vpaddd %ymm3,%ymm0,%ymm0
 381:	c5 ed fe c0          	vpaddd %ymm0,%ymm2,%ymm0
 385:	c5 f9 6e d0          	vmovd  %eax,%xmm2
 389:	b8 86 4a 00 00       	mov    $0x4a86,%eax
 38e:	c5 fd 72 d0 09       	vpsrld $0x9,%ymm0,%ymm0
 393:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 398:	c5 fd fe c0          	vpaddd %ymm0,%ymm0,%ymm0
 39c:	c4 e2 7d 39 c2       	vpminsd %ymm2,%ymm0,%ymm0
 3a1:	c5 f9 6e d0          	vmovd  %eax,%xmm2
 3a5:	b8 00 9f ab fd       	mov    $0xfdab9f00,%eax
 3aa:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 3af:	c4 e2 7d 40 c2       	vpmulld %ymm2,%ymm0,%ymm0
 3b4:	c5 f9 6e d0          	vmovd  %eax,%xmm2
 3b8:	b8 40 00 00 00       	mov    $0x40,%eax
 3bd:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 3c2:	c5 fd fe c2          	vpaddd %ymm2,%ymm0,%ymm0
 3c6:	c5 f9 6e d0          	vmovd  %eax,%xmm2
 3ca:	b8 ff 00 00 00       	mov    $0xff,%eax
 3cf:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 3d4:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 3d9:	c5 fd fe c2          	vpaddd %ymm2,%ymm0,%ymm0
 3dd:	c5 f9 6e d0          	vmovd  %eax,%xmm2
 3e1:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 3e6:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 3eb:	c4 e2 7d 39 c2       	vpminsd %ymm2,%ymm0,%ymm0
 3f0:	c5 e9 ef d2          	vpxor  %xmm2,%xmm2,%xmm2
 3f4:	c4 e2 6d 3d d0       	vpmaxsd %ymm0,%ymm2,%ymm2
 3f9:	c5 fd 6f c1          	vmovdqa %ymm1,%ymm0
 3fd:	84 d2                	test   %dl,%dl
 3ff:	74 08                	je     409 <candidate_block+0x409>
 401:	c5 fd 6f c5          	vmovdqa %ymm5,%ymm0
 405:	c5 fd 6f e9          	vmovdqa %ymm1,%ymm5
 409:	b8 88 0c 00 00       	mov    $0xc88,%eax
 40e:	c5 f9 6e c8          	vmovd  %eax,%xmm1
 412:	b8 de 20 00 00       	mov    $0x20de,%eax
 417:	c4 e2 7d 58 c9       	vpbroadcastd %xmm1,%ymm1
 41c:	c4 e2 7d 40 c1       	vpmulld %ymm1,%ymm0,%ymm0
 421:	c5 f9 6e c8          	vmovd  %eax,%xmm1
 425:	b8 87 40 00 00       	mov    $0x4087,%eax
 42a:	c4 e2 7d 58 c9       	vpbroadcastd %xmm1,%ymm1
 42f:	c4 e2 55 40 c9       	vpmulld %ymm1,%ymm5,%ymm1
 434:	c5 fd fe c1          	vpaddd %ymm1,%ymm0,%ymm0
 438:	c5 f9 6e c8          	vmovd  %eax,%xmm1
 43c:	b8 00 01 08 00       	mov    $0x80100,%eax
 441:	c4 e2 7d 58 c9       	vpbroadcastd %xmm1,%ymm1
 446:	c5 f9 6e d8          	vmovd  %eax,%xmm3
 44a:	b8 ff 7f 00 00       	mov    $0x7fff,%eax
 44f:	c4 e2 35 40 c9       	vpmulld %ymm1,%ymm9,%ymm1
 454:	c4 e2 7d 58 db       	vpbroadcastd %xmm3,%ymm3
 459:	c5 f5 fe cb          	vpaddd %ymm3,%ymm1,%ymm1
 45d:	c5 fd fe c1          	vpaddd %ymm1,%ymm0,%ymm0
 461:	c5 f9 6e c8          	vmovd  %eax,%xmm1
 465:	b8 86 4a 00 00       	mov    $0x4a86,%eax
 46a:	c5 fd 72 d0 09       	vpsrld $0x9,%ymm0,%ymm0
 46f:	c4 e2 7d 58 c9       	vpbroadcastd %xmm1,%ymm1
 474:	c5 fd fe c0          	vpaddd %ymm0,%ymm0,%ymm0
 478:	c4 e2 7d 39 c1       	vpminsd %ymm1,%ymm0,%ymm0
 47d:	c5 f9 6e c8          	vmovd  %eax,%xmm1
 481:	b8 00 9f ab fd       	mov    $0xfdab9f00,%eax
 486:	c4 e2 7d 58 c9       	vpbroadcastd %xmm1,%ymm1
 48b:	c4 e2 7d 40 c1       	vpmulld %ymm1,%ymm0,%ymm0
 490:	c5 f9 6e c8          	vmovd  %eax,%xmm1
 494:	b8 40 00 00 00       	mov    $0x40,%eax
 499:	c4 e2 7d 58 c9       	vpbroadcastd %xmm1,%ymm1
 49e:	c5 fd fe c1          	vpaddd %ymm1,%ymm0,%ymm0
 4a2:	c5 f9 6e c8          	vmovd  %eax,%xmm1
 4a6:	b8 ff 00 00 00       	mov    $0xff,%eax
 4ab:	c4 e2 7d 58 c9       	vpbroadcastd %xmm1,%ymm1
 4b0:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 4b5:	c5 fd fe c1          	vpaddd %ymm1,%ymm0,%ymm0
 4b9:	c5 f9 6e c8          	vmovd  %eax,%xmm1
 4bd:	c4 e2 7d 58 c9       	vpbroadcastd %xmm1,%ymm1
 4c2:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 4c7:	c4 e2 7d 39 c1       	vpminsd %ymm1,%ymm0,%ymm0
 4cc:	c5 f1 ef c9          	vpxor  %xmm1,%xmm1,%xmm1
 4d0:	c4 e2 75 3d c0       	vpmaxsd %ymm0,%ymm1,%ymm0
 4d5:	c4 e3 7d 39 d1 01    	vextracti128 $0x1,%ymm2,%xmm1
 4db:	c4 e2 69 2b d1       	vpackusdw %xmm1,%xmm2,%xmm2
 4e0:	c4 e3 7d 39 c1 01    	vextracti128 $0x1,%ymm0,%xmm1
 4e6:	c4 e2 79 2b c1       	vpackusdw %xmm1,%xmm0,%xmm0
 4eb:	c5 e9 67 d0          	vpackuswb %xmm0,%xmm2,%xmm2
 4ef:	c5 f9 73 da 08       	vpsrldq $0x8,%xmm2,%xmm0
 4f4:	c5 e9 60 d0          	vpunpcklbw %xmm0,%xmm2,%xmm2
 4f8:	c5 fa 7f 14 0f       	vmovdqu %xmm2,(%rdi,%rcx,1)
 4fd:	c5 f8 77             	vzeroupper
 500:	c3                   	ret
 501:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
 508:	c4 c1 79 db 51 ff    	vpand  -0x1(%r9),%xmm0,%xmm2
 50e:	c4 41 15 fe e9       	vpaddd %ymm9,%ymm13,%ymm13
 513:	c5 f9 db 46 02       	vpand  0x2(%rsi),%xmm0,%xmm0
 518:	c5 15 fe e3          	vpaddd %ymm3,%ymm13,%ymm12
 51c:	c5 25 fe dc          	vpaddd %ymm4,%ymm11,%ymm11
 520:	c4 e2 7d 33 d2       	vpmovzxwd %xmm2,%ymm2
 525:	c4 41 2d fe d0       	vpaddd %ymm8,%ymm10,%ymm10
 52a:	c5 f5 fe cd          	vpaddd %ymm5,%ymm1,%ymm1
 52e:	c5 1d fe e2          	vpaddd %ymm2,%ymm12,%ymm12
 532:	c5 cd fe d7          	vpaddd %ymm7,%ymm6,%ymm2
 536:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
 53b:	c5 25 fe f2          	vpaddd %ymm2,%ymm11,%ymm14
 53f:	c5 f5 fe d2          	vpaddd %ymm2,%ymm1,%ymm2
 543:	c5 7d 7f cd          	vmovdqa %ymm9,%ymm5
 547:	c4 c1 2d fe cf       	vpaddd %ymm15,%ymm10,%ymm1
 54c:	c5 b5 fe db          	vpaddd %ymm3,%ymm9,%ymm3
 550:	c4 c1 1d 72 d4 02    	vpsrld $0x2,%ymm12,%ymm12
 556:	c4 41 05 fe d8       	vpaddd %ymm8,%ymm15,%ymm11
 55b:	c5 f5 fe c8          	vpaddd %ymm0,%ymm1,%ymm1
 55f:	c5 dd 72 d3 01       	vpsrld $0x1,%ymm3,%ymm4
 564:	c4 41 7d 6f f8       	vmovdqa %ymm8,%ymm15
 569:	c5 fd 6f de          	vmovdqa %ymm6,%ymm3
 56d:	c5 fd 6f c7          	vmovdqa %ymm7,%ymm0
 571:	c4 c1 25 72 d3 01    	vpsrld $0x1,%ymm11,%ymm11
 577:	c5 f5 72 d1 02       	vpsrld $0x2,%ymm1,%ymm1
 57c:	c4 c1 4d 72 d2 01    	vpsrld $0x1,%ymm10,%ymm6
 582:	c4 c1 45 72 d5 01    	vpsrld $0x1,%ymm13,%ymm7
 588:	c5 b5 72 d2 02       	vpsrld $0x2,%ymm2,%ymm9
 58d:	c4 c1 3d 72 d6 02    	vpsrld $0x2,%ymm14,%ymm8
 593:	e9 8e fb ff ff       	jmp    126 <candidate_block+0x126>
