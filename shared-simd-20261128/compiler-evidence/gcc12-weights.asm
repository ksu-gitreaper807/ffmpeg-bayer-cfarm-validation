
/job/outputs/bayer-gray/middle-ground/gcc12-weights.o:     file format elf64-x86-64


Disassembly of section .text:

0000000000000000 <candidate_block>:
   0:	55                   	push   %rbp
   1:	49 89 cb             	mov    %rcx,%r11
   4:	49 89 fa             	mov    %rdi,%r10
   7:	48 8d 0c 37          	lea    (%rdi,%rsi,1),%rcx
   b:	49 29 f2             	sub    %rsi,%r10
   e:	49 89 d1             	mov    %rdx,%r9
  11:	48 01 ce             	add    %rcx,%rsi
  14:	48 89 e5             	mov    %rsp,%rbp
  17:	53                   	push   %rbx
  18:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  1c:	48 83 ec 08          	sub    $0x8,%rsp
  20:	45 85 c0             	test   %r8d,%r8d
  23:	0f 84 57 03 00 00    	je     380 <candidate_block+0x380>
  29:	ba de 20 00 00       	mov    $0x20de,%edx
  2e:	b8 88 0c 00 00       	mov    $0xc88,%eax
  33:	41 83 f8 03          	cmp    $0x3,%r8d
  37:	0f 84 43 03 00 00    	je     380 <candidate_block+0x380>
  3d:	48 bb ff 00 ff 00 ff 	movabs $0xff00ff00ff00ff,%rbx
  44:	00 ff 00 
  47:	c4 e1 f9 6e cb       	vmovq  %rbx,%xmm1
  4c:	c5 f1 6c c9          	vpunpcklqdq %xmm1,%xmm1,%xmm1
  50:	c5 f1 db 47 02       	vpand  0x2(%rdi),%xmm1,%xmm0
  55:	c5 71 db 66 01       	vpand  0x1(%rsi),%xmm1,%xmm12
  5a:	c5 71 db 1e          	vpand  (%rsi),%xmm1,%xmm11
  5e:	c5 71 db 51 ff       	vpand  -0x1(%rcx),%xmm1,%xmm10
  63:	c5 71 db 79 01       	vpand  0x1(%rcx),%xmm1,%xmm15
  68:	c4 c1 71 db 72 01    	vpand  0x1(%r10),%xmm1,%xmm6
  6e:	c4 62 7d 33 f0       	vpmovzxwd %xmm0,%ymm14
  73:	c5 f1 db 27          	vpand  (%rdi),%xmm1,%xmm4
  77:	c5 f1 db 51 02       	vpand  0x2(%rcx),%xmm1,%xmm2
  7c:	c4 42 7d 33 e4       	vpmovzxwd %xmm12,%ymm12
  81:	c5 f1 db 47 ff       	vpand  -0x1(%rdi),%xmm1,%xmm0
  86:	c5 f1 db 7f 01       	vpand  0x1(%rdi),%xmm1,%xmm7
  8b:	c4 42 7d 33 db       	vpmovzxwd %xmm11,%ymm11
  90:	c4 c1 71 db 1a       	vpand  (%r10),%xmm1,%xmm3
  95:	c5 71 db 01          	vpand  (%rcx),%xmm1,%xmm8
  99:	c4 42 7d 33 d2       	vpmovzxwd %xmm10,%ymm10
  9e:	c4 42 7d 33 ff       	vpmovzxwd %xmm15,%ymm15
  a3:	c4 e2 7d 33 f6       	vpmovzxwd %xmm6,%ymm6
  a8:	c4 e2 7d 33 e4       	vpmovzxwd %xmm4,%ymm4
  ad:	c4 e2 7d 33 d2       	vpmovzxwd %xmm2,%ymm2
  b2:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
  b7:	c4 e2 7d 33 ff       	vpmovzxwd %xmm7,%ymm7
  bc:	c4 e2 7d 33 db       	vpmovzxwd %xmm3,%ymm3
  c1:	c4 42 7d 33 c0       	vpmovzxwd %xmm8,%ymm8
  c6:	41 83 f8 01          	cmp    $0x1,%r8d
  ca:	0f 8e c0 02 00 00    	jle    390 <candidate_block+0x390>
  d0:	c5 fd fe ef          	vpaddd %ymm7,%ymm0,%ymm5
  d4:	c4 c1 71 db 42 02    	vpand  0x2(%r10),%xmm1,%xmm0
  da:	c4 c1 6d fe d0       	vpaddd %ymm8,%ymm2,%ymm2
  df:	c5 f1 db 4e ff       	vpand  -0x1(%rsi),%xmm1,%xmm1
  e4:	c4 41 65 fe c8       	vpaddd %ymm8,%ymm3,%ymm9
  e9:	c5 ed fe db          	vpaddd %ymm3,%ymm2,%ymm3
  ed:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
  f2:	c5 cd fe f4          	vpaddd %ymm4,%ymm6,%ymm6
  f6:	c4 41 0d fe f7       	vpaddd %ymm15,%ymm14,%ymm14
  fb:	c5 e5 fe d8          	vpaddd %ymm0,%ymm3,%ymm3
  ff:	c4 e2 7d 33 c9       	vpmovzxwd %xmm1,%ymm1
 104:	c4 c1 55 fe c4       	vpaddd %ymm12,%ymm5,%ymm0
 109:	c5 fd fe c1          	vpaddd %ymm1,%ymm0,%ymm0
 10d:	c5 0d fe f6          	vpaddd %ymm6,%ymm14,%ymm14
 111:	c5 ed 72 d2 01       	vpsrld $0x1,%ymm2,%ymm2
 116:	c5 fd 72 d0 02       	vpsrld $0x2,%ymm0,%ymm0
 11b:	c5 85 fe f4          	vpaddd %ymm4,%ymm15,%ymm6
 11f:	c4 41 25 fe da       	vpaddd %ymm10,%ymm11,%ymm11
 124:	c5 fd 7f 54 24 88    	vmovdqa %ymm2,-0x78(%rsp)
 12a:	c5 1d fe e7          	vpaddd %ymm7,%ymm12,%ymm12
 12e:	c4 c1 4d fe f3       	vpaddd %ymm11,%ymm6,%ymm6
 133:	c5 fd 7f 44 24 c8    	vmovdqa %ymm0,-0x38(%rsp)
 139:	c4 c1 35 72 d1 01    	vpsrld $0x1,%ymm9,%ymm9
 13f:	c4 c1 7d 72 d4 01    	vpsrld $0x1,%ymm12,%ymm0
 145:	c5 e5 72 d3 02       	vpsrld $0x2,%ymm3,%ymm3
 14a:	c5 fd 7f 44 24 e8    	vmovdqa %ymm0,-0x18(%rsp)
 150:	c5 fd 72 d5 01       	vpsrld $0x1,%ymm5,%ymm0
 155:	c5 d5 72 d6 02       	vpsrld $0x2,%ymm6,%ymm5
 15a:	c4 c1 75 72 d6 02    	vpsrld $0x2,%ymm14,%ymm1
 160:	c5 fd 7f 6c 24 a8    	vmovdqa %ymm5,-0x58(%rsp)
 166:	c5 f9 6e e8          	vmovd  %eax,%xmm5
 16a:	b8 87 40 00 00       	mov    $0x4087,%eax
 16f:	c5 f9 6e f2          	vmovd  %edx,%xmm6
 173:	c5 f9 6e d0          	vmovd  %eax,%xmm2
 177:	c4 e2 7d 58 ed       	vpbroadcastd %xmm5,%ymm5
 17c:	c4 e2 7d 58 f6       	vpbroadcastd %xmm6,%ymm6
 181:	b8 00 01 08 00       	mov    $0x80100,%eax
 186:	c4 e2 7d 58 d2       	vpbroadcastd %xmm2,%ymm2
 18b:	c4 e2 55 40 c0       	vpmulld %ymm0,%ymm5,%ymm0
 190:	c5 79 6e f0          	vmovd  %eax,%xmm14
 194:	b8 ff 7f 00 00       	mov    $0x7fff,%eax
 199:	c4 e2 5d 40 e2       	vpmulld %ymm2,%ymm4,%ymm4
 19e:	c4 42 4d 40 c9       	vpmulld %ymm9,%ymm6,%ymm9
 1a3:	c4 42 7d 58 f6       	vpbroadcastd %xmm14,%ymm14
 1a8:	c4 e2 55 40 ff       	vpmulld %ymm7,%ymm5,%ymm7
 1ad:	c4 e2 75 40 ca       	vpmulld %ymm2,%ymm1,%ymm1
 1b2:	c5 79 6e e8          	vmovd  %eax,%xmm13
 1b6:	b8 86 4a 00 00       	mov    $0x4a86,%eax
 1bb:	c4 e2 4d 40 db       	vpmulld %ymm3,%ymm6,%ymm3
 1c0:	c4 42 7d 58 ed       	vpbroadcastd %xmm13,%ymm13
 1c5:	c5 79 6e e0          	vmovd  %eax,%xmm12
 1c9:	b8 00 9f ab fd       	mov    $0xfdab9f00,%eax
 1ce:	c4 42 7d 58 e4       	vpbroadcastd %xmm12,%ymm12
 1d3:	c4 42 4d 40 c0       	vpmulld %ymm8,%ymm6,%ymm8
 1d8:	c5 79 6e d8          	vmovd  %eax,%xmm11
 1dc:	b8 40 00 00 00       	mov    $0x40,%eax
 1e1:	c4 42 7d 58 db       	vpbroadcastd %xmm11,%ymm11
 1e6:	c5 79 6e d0          	vmovd  %eax,%xmm10
 1ea:	b8 ff 00 00 00       	mov    $0xff,%eax
 1ef:	c4 e2 4d 40 74 24 88 	vpmulld -0x78(%rsp),%ymm6,%ymm6
 1f6:	c4 41 35 fe ce       	vpaddd %ymm14,%ymm9,%ymm9
 1fb:	c5 fd fe c4          	vpaddd %ymm4,%ymm0,%ymm0
 1ff:	c4 42 7d 58 d2       	vpbroadcastd %xmm10,%ymm10
 204:	c4 c1 7d fe c1       	vpaddd %ymm9,%ymm0,%ymm0
 209:	c5 c5 fe c9          	vpaddd %ymm1,%ymm7,%ymm1
 20d:	c5 79 6e c8          	vmovd  %eax,%xmm9
 211:	c4 c1 65 fe de       	vpaddd %ymm14,%ymm3,%ymm3
 216:	c5 fd 72 d0 09       	vpsrld $0x9,%ymm0,%ymm0
 21b:	c4 42 7d 58 c9       	vpbroadcastd %xmm9,%ymm9
 220:	c5 f5 fe cb          	vpaddd %ymm3,%ymm1,%ymm1
 224:	c5 fd fe c0          	vpaddd %ymm0,%ymm0,%ymm0
 228:	c5 d9 ef e4          	vpxor  %xmm4,%xmm4,%xmm4
 22c:	c5 f5 72 d1 09       	vpsrld $0x9,%ymm1,%ymm1
 231:	c4 c2 7d 39 c5       	vpminsd %ymm13,%ymm0,%ymm0
 236:	c5 f5 fe c9          	vpaddd %ymm1,%ymm1,%ymm1
 23a:	c4 c2 7d 40 c4       	vpmulld %ymm12,%ymm0,%ymm0
 23f:	c4 c2 75 39 cd       	vpminsd %ymm13,%ymm1,%ymm1
 244:	c4 c2 75 40 cc       	vpmulld %ymm12,%ymm1,%ymm1
 249:	c4 c1 7d fe c3       	vpaddd %ymm11,%ymm0,%ymm0
 24e:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 253:	c4 c1 75 fe cb       	vpaddd %ymm11,%ymm1,%ymm1
 258:	c4 c1 7d fe c2       	vpaddd %ymm10,%ymm0,%ymm0
 25d:	c5 f5 72 e1 0e       	vpsrad $0xe,%ymm1,%ymm1
 262:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 267:	c4 c1 75 fe ca       	vpaddd %ymm10,%ymm1,%ymm1
 26c:	c4 c2 7d 39 c1       	vpminsd %ymm9,%ymm0,%ymm0
 271:	c5 f5 72 e1 07       	vpsrad $0x7,%ymm1,%ymm1
 276:	c4 e2 5d 3d c0       	vpmaxsd %ymm0,%ymm4,%ymm0
 27b:	c4 c2 75 39 c9       	vpminsd %ymm9,%ymm1,%ymm1
 280:	c4 e3 7d 39 c3 01    	vextracti128 $0x1,%ymm0,%xmm3
 286:	c4 e2 5d 3d c9       	vpmaxsd %ymm1,%ymm4,%ymm1
 28b:	c4 e2 79 2b c3       	vpackusdw %xmm3,%xmm0,%xmm0
 290:	c4 e3 7d 39 cb 01    	vextracti128 $0x1,%ymm1,%xmm3
 296:	c4 e2 71 2b cb       	vpackusdw %xmm3,%xmm1,%xmm1
 29b:	c5 f9 67 c9          	vpackuswb %xmm1,%xmm0,%xmm1
 29f:	c5 f9 73 d9 08       	vpsrldq $0x8,%xmm1,%xmm0
 2a4:	c5 f1 60 c8          	vpunpcklbw %xmm0,%xmm1,%xmm1
 2a8:	c4 e2 6d 40 44 24 a8 	vpmulld -0x58(%rsp),%ymm2,%ymm0
 2af:	c4 c1 7d fe c0       	vpaddd %ymm8,%ymm0,%ymm0
 2b4:	c4 c1 7a 7f 09       	vmovdqu %xmm1,(%r9)
 2b9:	c4 e2 55 40 4c 24 c8 	vpmulld -0x38(%rsp),%ymm5,%ymm1
 2c0:	c4 c1 75 fe ce       	vpaddd %ymm14,%ymm1,%ymm1
 2c5:	c4 e2 55 40 6c 24 e8 	vpmulld -0x18(%rsp),%ymm5,%ymm5
 2cc:	c5 fd fe c1          	vpaddd %ymm1,%ymm0,%ymm0
 2d0:	c4 e2 05 40 ca       	vpmulld %ymm2,%ymm15,%ymm1
 2d5:	c4 c1 55 fe ee       	vpaddd %ymm14,%ymm5,%ymm5
 2da:	c5 fd 72 d0 09       	vpsrld $0x9,%ymm0,%ymm0
 2df:	c5 fd fe c0          	vpaddd %ymm0,%ymm0,%ymm0
 2e3:	c4 c2 7d 39 c5       	vpminsd %ymm13,%ymm0,%ymm0
 2e8:	c4 c2 7d 40 c4       	vpmulld %ymm12,%ymm0,%ymm0
 2ed:	c5 f5 fe ce          	vpaddd %ymm6,%ymm1,%ymm1
 2f1:	c5 f5 fe cd          	vpaddd %ymm5,%ymm1,%ymm1
 2f5:	c5 f5 72 d1 09       	vpsrld $0x9,%ymm1,%ymm1
 2fa:	c5 f5 fe c9          	vpaddd %ymm1,%ymm1,%ymm1
 2fe:	c4 c2 75 39 cd       	vpminsd %ymm13,%ymm1,%ymm1
 303:	c4 c1 7d fe c3       	vpaddd %ymm11,%ymm0,%ymm0
 308:	c4 c2 75 40 cc       	vpmulld %ymm12,%ymm1,%ymm1
 30d:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 312:	c4 c1 7d fe c2       	vpaddd %ymm10,%ymm0,%ymm0
 317:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 31c:	c4 c2 7d 39 c1       	vpminsd %ymm9,%ymm0,%ymm0
 321:	c4 e2 5d 3d c0       	vpmaxsd %ymm0,%ymm4,%ymm0
 326:	c4 c1 75 fe cb       	vpaddd %ymm11,%ymm1,%ymm1
 32b:	c5 f5 72 e1 0e       	vpsrad $0xe,%ymm1,%ymm1
 330:	c4 c1 75 fe ca       	vpaddd %ymm10,%ymm1,%ymm1
 335:	c5 f5 72 e1 07       	vpsrad $0x7,%ymm1,%ymm1
 33a:	c4 c2 75 39 c9       	vpminsd %ymm9,%ymm1,%ymm1
 33f:	c4 e2 5d 3d e1       	vpmaxsd %ymm1,%ymm4,%ymm4
 344:	c4 e3 7d 39 c1 01    	vextracti128 $0x1,%ymm0,%xmm1
 34a:	c4 e2 79 2b c1       	vpackusdw %xmm1,%xmm0,%xmm0
 34f:	c4 e3 7d 39 e1 01    	vextracti128 $0x1,%ymm4,%xmm1
 355:	c4 e2 59 2b e1       	vpackusdw %xmm1,%xmm4,%xmm4
 35a:	c5 f9 67 c4          	vpackuswb %xmm4,%xmm0,%xmm0
 35e:	c5 f1 73 d8 08       	vpsrldq $0x8,%xmm0,%xmm1
 363:	c5 f9 60 c1          	vpunpcklbw %xmm1,%xmm0,%xmm0
 367:	c4 81 7a 7f 04 19    	vmovdqu %xmm0,(%r9,%r11,1)
 36d:	c5 f8 77             	vzeroupper
 370:	48 8b 5d f8          	mov    -0x8(%rbp),%rbx
 374:	c9                   	leave
 375:	c3                   	ret
 376:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
 37d:	00 00 00 
 380:	ba 88 0c 00 00       	mov    $0xc88,%edx
 385:	b8 de 20 00 00       	mov    $0x20de,%eax
 38a:	e9 ae fc ff ff       	jmp    3d <candidate_block+0x3d>
 38f:	90                   	nop
 390:	c4 c1 71 db 6a ff    	vpand  -0x1(%r10),%xmm1,%xmm5
 396:	c4 41 2d fe d7       	vpaddd %ymm15,%ymm10,%ymm10
 39b:	c4 41 45 fe e8       	vpaddd %ymm8,%ymm7,%ymm13
 3a0:	c5 7d 7f 7c 24 88    	vmovdqa %ymm15,-0x78(%rsp)
 3a6:	c5 fd fe c3          	vpaddd %ymm3,%ymm0,%ymm0
 3aa:	c5 2d fe ce          	vpaddd %ymm6,%ymm10,%ymm9
 3ae:	c5 f1 db 4e 02       	vpand  0x2(%rsi),%xmm1,%xmm1
 3b3:	c5 7d 7f 44 24 a8    	vmovdqa %ymm8,-0x58(%rsp)
 3b9:	c4 e2 7d 33 ed       	vpmovzxwd %xmm5,%ymm5
 3be:	c5 85 fe f6          	vpaddd %ymm6,%ymm15,%ymm6
 3c2:	c5 9d fe d2          	vpaddd %ymm2,%ymm12,%ymm2
 3c6:	c5 35 fe cd          	vpaddd %ymm5,%ymm9,%ymm9
 3ca:	c4 c1 7d fe ed       	vpaddd %ymm13,%ymm0,%ymm5
 3cf:	c4 e2 7d 33 c9       	vpmovzxwd %xmm1,%ymm1
 3d4:	c5 8d fe c4          	vpaddd %ymm4,%ymm14,%ymm0
 3d8:	c5 e5 72 d6 01       	vpsrld $0x1,%ymm6,%ymm3
 3dd:	c5 a5 fe f4          	vpaddd %ymm4,%ymm11,%ymm6
 3e1:	c4 41 7d fe db       	vpaddd %ymm11,%ymm0,%ymm11
 3e6:	c5 cd 72 d6 01       	vpsrld $0x1,%ymm6,%ymm6
 3eb:	c4 c1 6d fe d5       	vpaddd %ymm13,%ymm2,%ymm2
 3f0:	c5 25 fe d9          	vpaddd %ymm1,%ymm11,%ymm11
 3f4:	c5 fd 7f 74 24 c8    	vmovdqa %ymm6,-0x38(%rsp)
 3fa:	c5 fd 6f cf          	vmovdqa %ymm7,%ymm1
 3fe:	c4 c1 4d 72 d3 02    	vpsrld $0x2,%ymm11,%ymm6
 404:	c5 c5 72 d0 01       	vpsrld $0x1,%ymm0,%ymm7
 409:	c5 fd 6f c4          	vmovdqa %ymm4,%ymm0
 40d:	c4 c1 35 72 d1 02    	vpsrld $0x2,%ymm9,%ymm9
 413:	c5 fd 7f 74 24 e8    	vmovdqa %ymm6,-0x18(%rsp)
 419:	c5 85 72 d2 02       	vpsrld $0x2,%ymm2,%ymm15
 41e:	c4 c1 3d 72 d2 01    	vpsrld $0x1,%ymm10,%ymm8
 424:	c5 dd 72 d5 02       	vpsrld $0x2,%ymm5,%ymm4
 429:	e9 38 fd ff ff       	jmp    166 <candidate_block+0x166>
