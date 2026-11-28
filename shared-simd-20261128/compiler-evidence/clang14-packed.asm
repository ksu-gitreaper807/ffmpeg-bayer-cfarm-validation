
/job/outputs/bayer-gray/middle-ground/clang14-packed.o:     file format elf64-x86-64


Disassembly of section .text:

0000000000000000 <candidate_block>:
   0:	55                   	push   %rbp
   1:	48 89 e5             	mov    %rsp,%rbp
   4:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
   8:	48 81 ec 80 01 00 00 	sub    $0x180,%rsp
   f:	48 89 f0             	mov    %rsi,%rax
  12:	48 f7 d8             	neg    %rax
  15:	41 83 f8 01          	cmp    $0x1,%r8d
  19:	0f 8f 3a 01 00 00    	jg     159 <candidate_block+0x159>
  1f:	c4 e2 79 79 35 00 00 	vpbroadcastw 0x0(%rip),%xmm6        # 28 <candidate_block+0x28>
  26:	00 00 
  28:	c5 c9 db 4c 07 ff    	vpand  -0x1(%rdi,%rax,1),%xmm6,%xmm1
  2e:	c5 c9 db 54 07 01    	vpand  0x1(%rdi,%rax,1),%xmm6,%xmm2
  34:	c5 c9 db 5c 37 ff    	vpand  -0x1(%rdi,%rsi,1),%xmm6,%xmm3
  3a:	c5 c9 db 7c 37 01    	vpand  0x1(%rdi,%rsi,1),%xmm6,%xmm7
  40:	c4 62 7d 33 e7       	vpmovzxwd %xmm7,%ymm12
  45:	c5 c1 fd c3          	vpaddw %xmm3,%xmm7,%xmm0
  49:	c5 f1 fd ca          	vpaddw %xmm2,%xmm1,%xmm1
  4d:	c5 f9 fd c9          	vpaddw %xmm1,%xmm0,%xmm1
  51:	c5 c9 db 1c 07       	vpand  (%rdi,%rax,1),%xmm6,%xmm3
  56:	c5 b9 71 d1 02       	vpsrlw $0x2,%xmm1,%xmm8
  5b:	c5 c9 db 67 ff       	vpand  -0x1(%rdi),%xmm6,%xmm4
  60:	c5 d9 fd db          	vpaddw %xmm3,%xmm4,%xmm3
  64:	c5 c9 db 6f 01       	vpand  0x1(%rdi),%xmm6,%xmm5
  69:	c5 c9 db 24 37       	vpand  (%rdi,%rsi,1),%xmm6,%xmm4
  6e:	c4 62 7d 33 f5       	vpmovzxwd %xmm5,%ymm14
  73:	c4 62 7d 33 ec       	vpmovzxwd %xmm4,%ymm13
  78:	c5 d1 fd e4          	vpaddw %xmm4,%xmm5,%xmm4
  7c:	c5 e1 fd dc          	vpaddw %xmm4,%xmm3,%xmm3
  80:	c5 a9 71 d3 02       	vpsrlw $0x2,%xmm3,%xmm10
  85:	c5 c9 db 27          	vpand  (%rdi),%xmm6,%xmm4
  89:	c4 62 7d 33 cc       	vpmovzxwd %xmm4,%ymm9
  8e:	c5 7d 7f 8c 24 00 01 	vmovdqa %ymm9,0x100(%rsp)
  95:	00 00 
  97:	c5 c9 db 6f 02       	vpand  0x2(%rdi),%xmm6,%xmm5
  9c:	c5 d1 fd e4          	vpaddw %xmm4,%xmm5,%xmm4
  a0:	c4 e2 7d 33 e4       	vpmovzxwd %xmm4,%ymm4
  a5:	c5 85 72 d4 01       	vpsrld $0x1,%ymm4,%ymm15
  aa:	c5 7d 7f bc 24 e0 00 	vmovdqa %ymm15,0xe0(%rsp)
  b1:	00 00 
  b3:	c5 f9 71 d0 01       	vpsrlw $0x1,%xmm0,%xmm0
  b8:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
  bd:	c5 fd 7f 44 24 40    	vmovdqa %ymm0,0x40(%rsp)
  c3:	c5 fd 7f 84 24 40 01 	vmovdqa %ymm0,0x140(%rsp)
  ca:	00 00 
  cc:	c5 c9 db 04 77       	vpand  (%rdi,%rsi,2),%xmm6,%xmm0
  d1:	c5 c1 fd d2          	vpaddw %xmm2,%xmm7,%xmm2
  d5:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
  da:	c5 b5 fe f8          	vpaddd %ymm0,%ymm9,%ymm7
  de:	c5 a5 72 d7 01       	vpsrld $0x1,%ymm7,%ymm11
  e3:	c5 7d 7f 9c 24 c0 00 	vmovdqa %ymm11,0xc0(%rsp)
  ea:	00 00 
  ec:	c5 7d 7f 64 24 60    	vmovdqa %ymm12,0x60(%rsp)
  f2:	c5 7d 7f a4 24 20 01 	vmovdqa %ymm12,0x120(%rsp)
  f9:	00 00 
  fb:	c5 c9 db 4c 37 02    	vpand  0x2(%rdi,%rsi,1),%xmm6,%xmm1
 101:	c5 99 71 d2 01       	vpsrlw $0x1,%xmm2,%xmm12
 106:	c4 e2 7d 33 c9       	vpmovzxwd %xmm1,%ymm1
 10b:	c5 c9 db 6c 77 01    	vpand  0x1(%rdi,%rsi,2),%xmm6,%xmm5
 111:	c4 e2 7d 33 ed       	vpmovzxwd %xmm5,%ymm5
 116:	c5 f5 fe cd          	vpaddd %ymm5,%ymm1,%ymm1
 11a:	c5 7d 7f 6c 24 20    	vmovdqa %ymm13,0x20(%rsp)
 120:	c5 7d 7f 34 24       	vmovdqa %ymm14,(%rsp)
 125:	c4 c1 15 fe ee       	vpaddd %ymm14,%ymm13,%ymm5
 12a:	c5 d5 fe c9          	vpaddd %ymm1,%ymm5,%ymm1
 12e:	c5 f5 72 d1 02       	vpsrld $0x2,%ymm1,%ymm1
 133:	c5 fd 7f 8c 24 80 00 	vmovdqa %ymm1,0x80(%rsp)
 13a:	00 00 
 13c:	c5 c9 db 4c 77 02    	vpand  0x2(%rdi,%rsi,2),%xmm6,%xmm1
 142:	c4 e2 7d 33 c9       	vpmovzxwd %xmm1,%ymm1
 147:	c5 fd fe c1          	vpaddd %ymm1,%ymm0,%ymm0
 14b:	c5 dd fe c0          	vpaddd %ymm0,%ymm4,%ymm0
 14f:	c5 cd 72 d0 02       	vpsrld $0x2,%ymm0,%ymm6
 154:	e9 2b 01 00 00       	jmp    284 <candidate_block+0x284>
 159:	c4 e2 79 79 3d 00 00 	vpbroadcastw 0x0(%rip),%xmm7        # 162 <candidate_block+0x162>
 160:	00 00 
 162:	c5 c1 db 0c 07       	vpand  (%rdi,%rax,1),%xmm7,%xmm1
 167:	c5 c1 db 04 37       	vpand  (%rdi,%rsi,1),%xmm7,%xmm0
 16c:	c4 62 7d 33 d8       	vpmovzxwd %xmm0,%ymm11
 171:	c5 f9 fd c9          	vpaddw %xmm1,%xmm0,%xmm1
 175:	c5 41 db 17          	vpand  (%rdi),%xmm7,%xmm10
 179:	c5 c1 db 57 ff       	vpand  -0x1(%rdi),%xmm7,%xmm2
 17e:	c5 c1 db 77 01       	vpand  0x1(%rdi),%xmm7,%xmm6
 183:	c5 b9 71 d1 01       	vpsrlw $0x1,%xmm1,%xmm8
 188:	c4 62 7d 33 fe       	vpmovzxwd %xmm6,%ymm15
 18d:	c5 c9 fd e2          	vpaddw %xmm2,%xmm6,%xmm4
 191:	c5 e9 71 d4 01       	vpsrlw $0x1,%xmm4,%xmm2
 196:	c4 62 7d 33 ca       	vpmovzxwd %xmm2,%ymm9
 19b:	c5 7d 7f 8c 24 00 01 	vmovdqa %ymm9,0x100(%rsp)
 1a2:	00 00 
 1a4:	c5 c1 db 54 07 02    	vpand  0x2(%rdi,%rax,1),%xmm7,%xmm2
 1aa:	c5 c1 db 6c 37 02    	vpand  0x2(%rdi,%rsi,1),%xmm7,%xmm5
 1b0:	c5 e9 fd d5          	vpaddw %xmm5,%xmm2,%xmm2
 1b4:	c5 f1 fd ca          	vpaddw %xmm2,%xmm1,%xmm1
 1b8:	c5 c1 db 5c 07 01    	vpand  0x1(%rdi,%rax,1),%xmm7,%xmm3
 1be:	c5 c1 db 57 02       	vpand  0x2(%rdi),%xmm7,%xmm2
 1c3:	c5 99 71 d1 02       	vpsrlw $0x2,%xmm1,%xmm12
 1c8:	c5 e1 fd ca          	vpaddw %xmm2,%xmm3,%xmm1
 1cc:	c5 c1 db 54 37 01    	vpand  0x1(%rdi,%rsi,1),%xmm7,%xmm2
 1d2:	c4 e2 7d 33 da       	vpmovzxwd %xmm2,%ymm3
 1d7:	c5 fd 7f 9c 24 80 00 	vmovdqa %ymm3,0x80(%rsp)
 1de:	00 00 
 1e0:	c5 a9 fd d2          	vpaddw %xmm2,%xmm10,%xmm2
 1e4:	c5 e9 fd c9          	vpaddw %xmm1,%xmm2,%xmm1
 1e8:	c5 f1 71 d1 02       	vpsrlw $0x2,%xmm1,%xmm1
 1ed:	c5 7d 7f bc 24 e0 00 	vmovdqa %ymm15,0xe0(%rsp)
 1f4:	00 00 
 1f6:	c5 7d 7f 5c 24 40    	vmovdqa %ymm11,0x40(%rsp)
 1fc:	c5 7d 7f 9c 24 40 01 	vmovdqa %ymm11,0x140(%rsp)
 203:	00 00 
 205:	c5 c1 db 5c 37 ff    	vpand  -0x1(%rdi,%rsi,1),%xmm7,%xmm3
 20b:	c4 e2 7d 33 c9       	vpmovzxwd %xmm1,%ymm1
 210:	c5 fd 7f 0c 24       	vmovdqa %ymm1,(%rsp)
 215:	c5 c1 db 0c 77       	vpand  (%rdi,%rsi,2),%xmm7,%xmm1
 21a:	c5 e1 fd c9          	vpaddw %xmm1,%xmm3,%xmm1
 21e:	c5 e9 fd c9          	vpaddw %xmm1,%xmm2,%xmm1
 222:	c5 f1 71 d1 02       	vpsrlw $0x2,%xmm1,%xmm1
 227:	c5 c1 db 54 77 ff    	vpand  -0x1(%rdi,%rsi,2),%xmm7,%xmm2
 22d:	c4 e2 7d 33 c9       	vpmovzxwd %xmm1,%ymm1
 232:	c5 fd 7f 4c 24 20    	vmovdqa %ymm1,0x20(%rsp)
 238:	c5 c1 db 4c 77 01    	vpand  0x1(%rdi,%rsi,2),%xmm7,%xmm1
 23e:	c5 e9 fd d1          	vpaddw %xmm1,%xmm2,%xmm2
 242:	c5 d9 fd d2          	vpaddw %xmm2,%xmm4,%xmm2
 246:	c5 e9 71 d2 02       	vpsrlw $0x2,%xmm2,%xmm2
 24b:	c4 62 7d 33 da       	vpmovzxwd %xmm2,%ymm11
 250:	c5 7d 7f 9c 24 c0 00 	vmovdqa %ymm11,0xc0(%rsp)
 257:	00 00 
 259:	c5 d1 fd c0          	vpaddw %xmm0,%xmm5,%xmm0
 25d:	c5 f9 71 d0 01       	vpsrlw $0x1,%xmm0,%xmm0
 262:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
 267:	c5 fd 7f 44 24 60    	vmovdqa %ymm0,0x60(%rsp)
 26d:	c5 fd 7f 84 24 20 01 	vmovdqa %ymm0,0x120(%rsp)
 274:	00 00 
 276:	c5 f1 fd c6          	vpaddw %xmm6,%xmm1,%xmm0
 27a:	c5 f9 71 d0 01       	vpsrlw $0x1,%xmm0,%xmm0
 27f:	c4 e2 7d 33 f0       	vpmovzxwd %xmm0,%ymm6
 284:	c5 fd 7f b4 24 a0 00 	vmovdqa %ymm6,0xa0(%rsp)
 28b:	00 00 
 28d:	c4 42 7d 33 c0       	vpmovzxwd %xmm8,%ymm8
 292:	c4 c2 7d 33 cc       	vpmovzxwd %xmm12,%ymm1
 297:	c4 42 7d 33 d2       	vpmovzxwd %xmm10,%ymm10
 29c:	41 83 f8 03          	cmp    $0x3,%r8d
 2a0:	74 09                	je     2ab <candidate_block+0x2ab>
 2a2:	45 85 c0             	test   %r8d,%r8d
 2a5:	0f 85 77 01 00 00    	jne    422 <candidate_block+0x422>
 2ab:	c4 e2 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm2        # 2b4 <candidate_block+0x2b4>
 2b2:	00 00 
 2b4:	c4 e2 35 40 c2       	vpmulld %ymm2,%ymm9,%ymm0
 2b9:	c4 e2 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm3        # 2c2 <candidate_block+0x2c2>
 2c0:	00 00 
 2c2:	c4 e2 2d 40 e3       	vpmulld %ymm3,%ymm10,%ymm4
 2c7:	c5 fd fe c4          	vpaddd %ymm4,%ymm0,%ymm0
 2cb:	c4 62 7d 58 0d 00 00 	vpbroadcastd 0x0(%rip),%ymm9        # 2d4 <candidate_block+0x2d4>
 2d2:	00 00 
 2d4:	c4 c2 3d 40 e1       	vpmulld %ymm9,%ymm8,%ymm4
 2d9:	c4 62 7d 58 25 00 00 	vpbroadcastd 0x0(%rip),%ymm12        # 2e2 <candidate_block+0x2e2>
 2e0:	00 00 
 2e2:	c5 9d fe e4          	vpaddd %ymm4,%ymm12,%ymm4
 2e6:	c5 fd fe c4          	vpaddd %ymm4,%ymm0,%ymm0
 2ea:	c5 fd 72 d0 08       	vpsrld $0x8,%ymm0,%ymm0
 2ef:	c4 62 7d 58 2d 00 00 	vpbroadcastd 0x0(%rip),%ymm13        # 2f8 <candidate_block+0x2f8>
 2f6:	00 00 
 2f8:	c5 95 db c0          	vpand  %ymm0,%ymm13,%ymm0
 2fc:	c4 62 7d 58 35 00 00 	vpbroadcastd 0x0(%rip),%ymm14        # 305 <candidate_block+0x305>
 303:	00 00 
 305:	c4 c2 7d 39 c6       	vpminsd %ymm14,%ymm0,%ymm0
 30a:	c5 7d 7f fc          	vmovdqa %ymm15,%ymm4
 30e:	c4 62 7d 58 3d 00 00 	vpbroadcastd 0x0(%rip),%ymm15        # 317 <candidate_block+0x317>
 315:	00 00 
 317:	c4 62 7d 58 05 00 00 	vpbroadcastd 0x0(%rip),%ymm8        # 320 <candidate_block+0x320>
 31e:	00 00 
 320:	c4 c2 7d 40 c7       	vpmulld %ymm15,%ymm0,%ymm0
 325:	c5 bd fe c0          	vpaddd %ymm0,%ymm8,%ymm0
 329:	c4 62 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm10        # 332 <candidate_block+0x332>
 330:	00 00 
 332:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 337:	c5 ad fe c0          	vpaddd %ymm0,%ymm10,%ymm0
 33b:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 340:	c4 e2 5d 40 e2       	vpmulld %ymm2,%ymm4,%ymm4
 345:	c4 e2 65 40 2c 24    	vpmulld (%rsp),%ymm3,%ymm5
 34b:	c5 dd fe ed          	vpaddd %ymm5,%ymm4,%ymm5
 34f:	c4 e2 7d 58 25 00 00 	vpbroadcastd 0x0(%rip),%ymm4        # 358 <candidate_block+0x358>
 356:	00 00 
 358:	c4 e2 7d 39 c4       	vpminsd %ymm4,%ymm0,%ymm0
 35d:	c4 c2 75 40 c9       	vpmulld %ymm9,%ymm1,%ymm1
 362:	c5 9d fe c9          	vpaddd %ymm1,%ymm12,%ymm1
 366:	c5 d5 fe e9          	vpaddd %ymm1,%ymm5,%ymm5
 36a:	c5 f1 ef c9          	vpxor  %xmm1,%xmm1,%xmm1
 36e:	c4 e2 7d 3d c1       	vpmaxsd %ymm1,%ymm0,%ymm0
 373:	c4 e3 7d 39 c7 01    	vextracti128 $0x1,%ymm0,%xmm7
 379:	c4 e2 79 2b c7       	vpackusdw %xmm7,%xmm0,%xmm0
 37e:	c5 d5 72 d5 08       	vpsrld $0x8,%ymm5,%ymm5
 383:	c5 95 db ed          	vpand  %ymm5,%ymm13,%ymm5
 387:	c4 c2 55 39 ee       	vpminsd %ymm14,%ymm5,%ymm5
 38c:	c4 c2 55 40 ef       	vpmulld %ymm15,%ymm5,%ymm5
 391:	c5 bd fe ed          	vpaddd %ymm5,%ymm8,%ymm5
 395:	c5 d5 72 e5 0e       	vpsrad $0xe,%ymm5,%ymm5
 39a:	c5 ad fe ed          	vpaddd %ymm5,%ymm10,%ymm5
 39e:	c5 d5 72 e5 07       	vpsrad $0x7,%ymm5,%ymm5
 3a3:	c4 e2 55 39 ec       	vpminsd %ymm4,%ymm5,%ymm5
 3a8:	c4 e2 55 3d e9       	vpmaxsd %ymm1,%ymm5,%ymm5
 3ad:	c4 e3 7d 39 ef 01    	vextracti128 $0x1,%ymm5,%xmm7
 3b3:	c4 e2 51 2b ef       	vpackusdw %xmm7,%xmm5,%xmm5
 3b8:	c5 f9 67 c5          	vpackuswb %xmm5,%xmm0,%xmm0
 3bc:	c4 e2 79 00 05 00 00 	vpshufb 0x0(%rip),%xmm0,%xmm0        # 3c5 <candidate_block+0x3c5>
 3c3:	00 00 
 3c5:	c5 fa 7f 02          	vmovdqu %xmm0,(%rdx)
 3c9:	c4 e2 25 40 c2       	vpmulld %ymm2,%ymm11,%ymm0
 3ce:	c4 e2 65 40 54 24 20 	vpmulld 0x20(%rsp),%ymm3,%ymm2
 3d5:	c5 fd fe c2          	vpaddd %ymm2,%ymm0,%ymm0
 3d9:	c4 e2 35 40 54 24 40 	vpmulld 0x40(%rsp),%ymm9,%ymm2
 3e0:	c5 9d fe d2          	vpaddd %ymm2,%ymm12,%ymm2
 3e4:	c5 fd fe c2          	vpaddd %ymm2,%ymm0,%ymm0
 3e8:	c5 fd 72 d0 08       	vpsrld $0x8,%ymm0,%ymm0
 3ed:	c5 95 db c0          	vpand  %ymm0,%ymm13,%ymm0
 3f1:	c4 c2 7d 39 c6       	vpminsd %ymm14,%ymm0,%ymm0
 3f6:	c4 c2 7d 40 c7       	vpmulld %ymm15,%ymm0,%ymm0
 3fb:	c5 bd fe c0          	vpaddd %ymm0,%ymm8,%ymm0
 3ff:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 404:	c5 ad fe c0          	vpaddd %ymm0,%ymm10,%ymm0
 408:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 40d:	c4 e2 7d 39 c4       	vpminsd %ymm4,%ymm0,%ymm0
 412:	c4 e2 7d 3d c9       	vpmaxsd %ymm1,%ymm0,%ymm1
 417:	c5 fd 6f 5c 24 60    	vmovdqa 0x60(%rsp),%ymm3
 41d:	e9 a9 01 00 00       	jmp    5cb <candidate_block+0x5cb>
 422:	c4 e2 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm2        # 42b <candidate_block+0x42b>
 429:	00 00 
 42b:	c4 e2 3d 40 c2       	vpmulld %ymm2,%ymm8,%ymm0
 430:	c4 e2 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm3        # 439 <candidate_block+0x439>
 437:	00 00 
 439:	c4 e2 2d 40 e3       	vpmulld %ymm3,%ymm10,%ymm4
 43e:	c4 e2 7d 58 2d 00 00 	vpbroadcastd 0x0(%rip),%ymm5        # 447 <candidate_block+0x447>
 445:	00 00 
 447:	c4 e2 55 40 b4 24 00 	vpmulld 0x100(%rsp),%ymm5,%ymm6
 44e:	01 00 00 
 451:	c5 dd fe e6          	vpaddd %ymm6,%ymm4,%ymm4
 455:	c4 e2 7d 58 35 00 00 	vpbroadcastd 0x0(%rip),%ymm6        # 45e <candidate_block+0x45e>
 45c:	00 00 
 45e:	c5 dd fe e6          	vpaddd %ymm6,%ymm4,%ymm4
 462:	c5 fd fe c4          	vpaddd %ymm4,%ymm0,%ymm0
 466:	c5 fd 72 d0 08       	vpsrld $0x8,%ymm0,%ymm0
 46b:	c4 e2 7d 58 3d 00 00 	vpbroadcastd 0x0(%rip),%ymm7        # 474 <candidate_block+0x474>
 472:	00 00 
 474:	c5 fd db c7          	vpand  %ymm7,%ymm0,%ymm0
 478:	c4 62 7d 58 0d 00 00 	vpbroadcastd 0x0(%rip),%ymm9        # 481 <candidate_block+0x481>
 47f:	00 00 
 481:	c4 c2 7d 39 c1       	vpminsd %ymm9,%ymm0,%ymm0
 486:	c4 62 7d 58 25 00 00 	vpbroadcastd 0x0(%rip),%ymm12        # 48f <candidate_block+0x48f>
 48d:	00 00 
 48f:	c4 62 7d 58 2d 00 00 	vpbroadcastd 0x0(%rip),%ymm13        # 498 <candidate_block+0x498>
 496:	00 00 
 498:	c4 c2 7d 40 c4       	vpmulld %ymm12,%ymm0,%ymm0
 49d:	c5 95 fe c0          	vpaddd %ymm0,%ymm13,%ymm0
 4a1:	c4 62 7d 58 35 00 00 	vpbroadcastd 0x0(%rip),%ymm14        # 4aa <candidate_block+0x4aa>
 4a8:	00 00 
 4aa:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 4af:	c5 8d fe c0          	vpaddd %ymm0,%ymm14,%ymm0
 4b3:	c4 62 7d 58 3d 00 00 	vpbroadcastd 0x0(%rip),%ymm15        # 4bc <candidate_block+0x4bc>
 4ba:	00 00 
 4bc:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 4c1:	c4 c2 7d 39 c7       	vpminsd %ymm15,%ymm0,%ymm0
 4c6:	c4 e2 75 40 ca       	vpmulld %ymm2,%ymm1,%ymm1
 4cb:	c4 e2 65 40 24 24    	vpmulld (%rsp),%ymm3,%ymm4
 4d1:	c5 f5 fe cc          	vpaddd %ymm4,%ymm1,%ymm1
 4d5:	c4 e2 55 40 a4 24 e0 	vpmulld 0xe0(%rsp),%ymm5,%ymm4
 4dc:	00 00 00 
 4df:	c5 dd fe e6          	vpaddd %ymm6,%ymm4,%ymm4
 4e3:	c5 f5 fe e4          	vpaddd %ymm4,%ymm1,%ymm4
 4e7:	c4 41 39 ef c0       	vpxor  %xmm8,%xmm8,%xmm8
 4ec:	c4 c2 7d 3d c0       	vpmaxsd %ymm8,%ymm0,%ymm0
 4f1:	c4 e3 7d 39 c1 01    	vextracti128 $0x1,%ymm0,%xmm1
 4f7:	c4 e2 79 2b c1       	vpackusdw %xmm1,%xmm0,%xmm0
 4fc:	c5 f5 72 d4 08       	vpsrld $0x8,%ymm4,%ymm1
 501:	c5 f5 db cf          	vpand  %ymm7,%ymm1,%ymm1
 505:	c4 c2 75 39 c9       	vpminsd %ymm9,%ymm1,%ymm1
 50a:	c4 c2 75 40 cc       	vpmulld %ymm12,%ymm1,%ymm1
 50f:	c5 95 fe c9          	vpaddd %ymm1,%ymm13,%ymm1
 513:	c5 f5 72 e1 0e       	vpsrad $0xe,%ymm1,%ymm1
 518:	c5 8d fe c9          	vpaddd %ymm1,%ymm14,%ymm1
 51c:	c5 f5 72 e1 07       	vpsrad $0x7,%ymm1,%ymm1
 521:	c4 c2 75 39 cf       	vpminsd %ymm15,%ymm1,%ymm1
 526:	c4 c2 75 3d c8       	vpmaxsd %ymm8,%ymm1,%ymm1
 52b:	c4 e3 7d 39 cc 01    	vextracti128 $0x1,%ymm1,%xmm4
 531:	c4 e2 71 2b cc       	vpackusdw %xmm4,%xmm1,%xmm1
 536:	c5 f9 67 c1          	vpackuswb %xmm1,%xmm0,%xmm0
 53a:	c4 e2 79 00 05 00 00 	vpshufb 0x0(%rip),%xmm0,%xmm0        # 543 <candidate_block+0x543>
 541:	00 00 
 543:	c5 fa 7f 02          	vmovdqu %xmm0,(%rdx)
 547:	c4 e2 6d 40 44 24 40 	vpmulld 0x40(%rsp),%ymm2,%ymm0
 54e:	c4 e2 65 40 4c 24 20 	vpmulld 0x20(%rsp),%ymm3,%ymm1
 555:	41 83 f8 03          	cmp    $0x3,%r8d
 559:	48 8d 84 24 40 01 00 	lea    0x140(%rsp),%rax
 560:	00 
 561:	48 8d b4 24 c0 00 00 	lea    0xc0(%rsp),%rsi
 568:	00 
 569:	48 0f 44 f0          	cmove  %rax,%rsi
 56d:	c4 e2 55 40 16       	vpmulld (%rsi),%ymm5,%ymm2
 572:	c5 fd fe c2          	vpaddd %ymm2,%ymm0,%ymm0
 576:	c5 fd fe c6          	vpaddd %ymm6,%ymm0,%ymm0
 57a:	c5 f5 fe c0          	vpaddd %ymm0,%ymm1,%ymm0
 57e:	c5 fd 72 d0 08       	vpsrld $0x8,%ymm0,%ymm0
 583:	c5 fd db c7          	vpand  %ymm7,%ymm0,%ymm0
 587:	c4 c2 7d 39 c1       	vpminsd %ymm9,%ymm0,%ymm0
 58c:	c4 c2 7d 40 c4       	vpmulld %ymm12,%ymm0,%ymm0
 591:	c5 95 fe c0          	vpaddd %ymm0,%ymm13,%ymm0
 595:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 59a:	c5 8d fe c0          	vpaddd %ymm0,%ymm14,%ymm0
 59e:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 5a3:	c4 c2 7d 39 c7       	vpminsd %ymm15,%ymm0,%ymm0
 5a8:	c4 c2 7d 3d c8       	vpmaxsd %ymm8,%ymm0,%ymm1
 5ad:	48 8d 84 24 20 01 00 	lea    0x120(%rsp),%rax
 5b4:	00 
 5b5:	48 8d b4 24 a0 00 00 	lea    0xa0(%rsp),%rsi
 5bc:	00 
 5bd:	48 0f 44 f0          	cmove  %rax,%rsi
 5c1:	c5 fd 6f 74 24 60    	vmovdqa 0x60(%rsp),%ymm6
 5c7:	c5 fd 6f 1e          	vmovdqa (%rsi),%ymm3
 5cb:	c4 e2 7d 58 05 00 00 	vpbroadcastd 0x0(%rip),%ymm0        # 5d4 <candidate_block+0x5d4>
 5d2:	00 00 
 5d4:	c4 e2 4d 40 c0       	vpmulld %ymm0,%ymm6,%ymm0
 5d9:	c4 e2 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm2        # 5e2 <candidate_block+0x5e2>
 5e0:	00 00 
 5e2:	c4 e2 6d 40 94 24 80 	vpmulld 0x80(%rsp),%ymm2,%ymm2
 5e9:	00 00 00 
 5ec:	c5 fd fe c2          	vpaddd %ymm2,%ymm0,%ymm0
 5f0:	c4 e2 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm2        # 5f9 <candidate_block+0x5f9>
 5f7:	00 00 
 5f9:	c4 e2 65 40 d2       	vpmulld %ymm2,%ymm3,%ymm2
 5fe:	c4 e2 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm3        # 607 <candidate_block+0x607>
 605:	00 00 
 607:	c5 ed fe d3          	vpaddd %ymm3,%ymm2,%ymm2
 60b:	c5 fd fe c2          	vpaddd %ymm2,%ymm0,%ymm0
 60f:	c5 fd 72 d0 08       	vpsrld $0x8,%ymm0,%ymm0
 614:	c4 e2 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm2        # 61d <candidate_block+0x61d>
 61b:	00 00 
 61d:	c5 fd db c2          	vpand  %ymm2,%ymm0,%ymm0
 621:	c4 e2 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm2        # 62a <candidate_block+0x62a>
 628:	00 00 
 62a:	c4 e2 7d 39 c2       	vpminsd %ymm2,%ymm0,%ymm0
 62f:	c4 e2 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm2        # 638 <candidate_block+0x638>
 636:	00 00 
 638:	c4 e2 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm3        # 641 <candidate_block+0x641>
 63f:	00 00 
 641:	c4 e2 7d 40 c2       	vpmulld %ymm2,%ymm0,%ymm0
 646:	c5 fd fe c3          	vpaddd %ymm3,%ymm0,%ymm0
 64a:	c4 e2 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm2        # 653 <candidate_block+0x653>
 651:	00 00 
 653:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 658:	c5 fd fe c2          	vpaddd %ymm2,%ymm0,%ymm0
 65c:	c4 e2 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm2        # 665 <candidate_block+0x665>
 663:	00 00 
 665:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 66a:	c4 e2 7d 39 c2       	vpminsd %ymm2,%ymm0,%ymm0
 66f:	c5 e9 ef d2          	vpxor  %xmm2,%xmm2,%xmm2
 673:	c4 e2 7d 3d c2       	vpmaxsd %ymm2,%ymm0,%ymm0
 678:	c4 e3 7d 39 ca 01    	vextracti128 $0x1,%ymm1,%xmm2
 67e:	c4 e2 71 2b ca       	vpackusdw %xmm2,%xmm1,%xmm1
 683:	c4 e3 7d 39 c2 01    	vextracti128 $0x1,%ymm0,%xmm2
 689:	c4 e2 79 2b c2       	vpackusdw %xmm2,%xmm0,%xmm0
 68e:	c5 f1 67 c0          	vpackuswb %xmm0,%xmm1,%xmm0
 692:	c4 e2 79 00 05 00 00 	vpshufb 0x0(%rip),%xmm0,%xmm0        # 69b <candidate_block+0x69b>
 699:	00 00 
 69b:	c5 fa 7f 04 0a       	vmovdqu %xmm0,(%rdx,%rcx,1)
 6a0:	48 89 ec             	mov    %rbp,%rsp
 6a3:	5d                   	pop    %rbp
 6a4:	c5 f8 77             	vzeroupper
 6a7:	c3                   	ret
