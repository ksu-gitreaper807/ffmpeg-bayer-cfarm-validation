
/job/outputs/bayer-gray/middle-ground/clang14-scalar.o:     file format elf64-x86-64


Disassembly of section .text:

0000000000000000 <candidate_block>:
   0:	55                   	push   %rbp
   1:	48 89 e5             	mov    %rsp,%rbp
   4:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
   8:	48 81 ec 40 01 00 00 	sub    $0x140,%rsp
   f:	48 89 f0             	mov    %rsi,%rax
  12:	48 f7 d8             	neg    %rax
  15:	41 83 f8 01          	cmp    $0x1,%r8d
  19:	0f 8f 31 01 00 00    	jg     150 <candidate_block+0x150>
  1f:	c4 e2 79 79 1d 00 00 	vpbroadcastw 0x0(%rip),%xmm3        # 28 <candidate_block+0x28>
  26:	00 00 
  28:	c5 e1 db 44 07 ff    	vpand  -0x1(%rdi,%rax,1),%xmm3,%xmm0
  2e:	c5 e1 db 4c 07 01    	vpand  0x1(%rdi,%rax,1),%xmm3,%xmm1
  34:	c5 e1 db 64 37 ff    	vpand  -0x1(%rdi,%rsi,1),%xmm3,%xmm4
  3a:	c5 e1 db 74 37 01    	vpand  0x1(%rdi,%rsi,1),%xmm3,%xmm6
  40:	c4 62 7d 33 f6       	vpmovzxwd %xmm6,%ymm14
  45:	c5 c9 fd e4          	vpaddw %xmm4,%xmm6,%xmm4
  49:	c5 f9 fd c1          	vpaddw %xmm1,%xmm0,%xmm0
  4d:	c5 d9 fd c0          	vpaddw %xmm0,%xmm4,%xmm0
  51:	c5 e1 db 2c 07       	vpand  (%rdi,%rax,1),%xmm3,%xmm5
  56:	c5 b9 71 d0 02       	vpsrlw $0x2,%xmm0,%xmm8
  5b:	c5 e1 db 47 ff       	vpand  -0x1(%rdi),%xmm3,%xmm0
  60:	c5 f9 fd c5          	vpaddw %xmm5,%xmm0,%xmm0
  64:	c5 e1 db 6f 01       	vpand  0x1(%rdi),%xmm3,%xmm5
  69:	c5 e1 db 3c 37       	vpand  (%rdi,%rsi,1),%xmm3,%xmm7
  6e:	c4 62 7d 33 cd       	vpmovzxwd %xmm5,%ymm9
  73:	c4 62 7d 33 ef       	vpmovzxwd %xmm7,%ymm13
  78:	c5 d1 fd ef          	vpaddw %xmm7,%xmm5,%xmm5
  7c:	c5 f9 fd c5          	vpaddw %xmm5,%xmm0,%xmm0
  80:	c5 a9 71 d0 02       	vpsrlw $0x2,%xmm0,%xmm10
  85:	c5 e1 db 2f          	vpand  (%rdi),%xmm3,%xmm5
  89:	c4 62 7d 33 dd       	vpmovzxwd %xmm5,%ymm11
  8e:	c5 7d 7f 9c 24 00 01 	vmovdqa %ymm11,0x100(%rsp)
  95:	00 00 
  97:	c5 e1 db 57 02       	vpand  0x2(%rdi),%xmm3,%xmm2
  9c:	c5 e9 fd d5          	vpaddw %xmm5,%xmm2,%xmm2
  a0:	c4 e2 7d 33 d2       	vpmovzxwd %xmm2,%ymm2
  a5:	c5 85 72 d2 01       	vpsrld $0x1,%ymm2,%ymm15
  aa:	c5 7d 7f bc 24 e0 00 	vmovdqa %ymm15,0xe0(%rsp)
  b1:	00 00 
  b3:	c5 d9 71 d4 01       	vpsrlw $0x1,%xmm4,%xmm4
  b8:	c4 e2 7d 33 c4       	vpmovzxwd %xmm4,%ymm0
  bd:	c5 fd 7f 84 24 a0 00 	vmovdqa %ymm0,0xa0(%rsp)
  c4:	00 00 
  c6:	c5 fd 7f 84 24 80 00 	vmovdqa %ymm0,0x80(%rsp)
  cd:	00 00 
  cf:	c5 e1 db 24 77       	vpand  (%rdi,%rsi,2),%xmm3,%xmm4
  d4:	c5 c9 fd c9          	vpaddw %xmm1,%xmm6,%xmm1
  d8:	c4 e2 7d 33 e4       	vpmovzxwd %xmm4,%ymm4
  dd:	c5 a5 fe f4          	vpaddd %ymm4,%ymm11,%ymm6
  e1:	c5 cd 72 d6 01       	vpsrld $0x1,%ymm6,%ymm6
  e6:	c5 fd 7f 74 24 40    	vmovdqa %ymm6,0x40(%rsp)
  ec:	c5 7d 7f 74 24 60    	vmovdqa %ymm14,0x60(%rsp)
  f2:	c5 e1 db 74 37 02    	vpand  0x2(%rdi,%rsi,1),%xmm3,%xmm6
  f8:	c5 99 71 d1 01       	vpsrlw $0x1,%xmm1,%xmm12
  fd:	c4 e2 7d 33 f6       	vpmovzxwd %xmm6,%ymm6
 102:	c5 e1 db 6c 77 01    	vpand  0x1(%rdi,%rsi,2),%xmm3,%xmm5
 108:	c4 e2 7d 33 ed       	vpmovzxwd %xmm5,%ymm5
 10d:	c5 cd fe ed          	vpaddd %ymm5,%ymm6,%ymm5
 111:	c5 7d 7f 2c 24       	vmovdqa %ymm13,(%rsp)
 116:	c4 c1 15 fe f1       	vpaddd %ymm9,%ymm13,%ymm6
 11b:	c5 cd fe ed          	vpaddd %ymm5,%ymm6,%ymm5
 11f:	c5 fd 72 d5 02       	vpsrld $0x2,%ymm5,%ymm0
 124:	c5 fd 7f 84 24 c0 00 	vmovdqa %ymm0,0xc0(%rsp)
 12b:	00 00 
 12d:	c5 e1 db 5c 77 02    	vpand  0x2(%rdi,%rsi,2),%xmm3,%xmm3
 133:	c4 e2 7d 33 db       	vpmovzxwd %xmm3,%ymm3
 138:	c5 dd fe db          	vpaddd %ymm3,%ymm4,%ymm3
 13c:	c5 ed fe d3          	vpaddd %ymm3,%ymm2,%ymm2
 140:	c5 ed 72 d2 02       	vpsrld $0x2,%ymm2,%ymm2
 145:	c5 fd 7f 54 24 20    	vmovdqa %ymm2,0x20(%rsp)
 14b:	e9 22 01 00 00       	jmp    272 <candidate_block+0x272>
 150:	c4 e2 79 79 25 00 00 	vpbroadcastw 0x0(%rip),%xmm4        # 159 <candidate_block+0x159>
 157:	00 00 
 159:	c5 d9 db 04 07       	vpand  (%rdi,%rax,1),%xmm4,%xmm0
 15e:	c5 d9 db 14 37       	vpand  (%rdi,%rsi,1),%xmm4,%xmm2
 163:	c4 62 7d 33 ca       	vpmovzxwd %xmm2,%ymm9
 168:	c5 e9 fd c8          	vpaddw %xmm0,%xmm2,%xmm1
 16c:	c5 59 db 17          	vpand  (%rdi),%xmm4,%xmm10
 170:	c5 d9 db 6f ff       	vpand  -0x1(%rdi),%xmm4,%xmm5
 175:	c5 d9 db 5f 01       	vpand  0x1(%rdi),%xmm4,%xmm3
 17a:	c5 b9 71 d1 01       	vpsrlw $0x1,%xmm1,%xmm8
 17f:	c4 62 7d 33 fb       	vpmovzxwd %xmm3,%ymm15
 184:	c5 e1 fd ed          	vpaddw %xmm5,%xmm3,%xmm5
 188:	c5 c9 71 d5 01       	vpsrlw $0x1,%xmm5,%xmm6
 18d:	c4 62 7d 33 de       	vpmovzxwd %xmm6,%ymm11
 192:	c5 7d 7f 9c 24 00 01 	vmovdqa %ymm11,0x100(%rsp)
 199:	00 00 
 19b:	c5 d9 db 74 07 02    	vpand  0x2(%rdi,%rax,1),%xmm4,%xmm6
 1a1:	c5 d9 db 44 37 02    	vpand  0x2(%rdi,%rsi,1),%xmm4,%xmm0
 1a7:	c5 c9 fd f0          	vpaddw %xmm0,%xmm6,%xmm6
 1ab:	c5 f1 fd ce          	vpaddw %xmm6,%xmm1,%xmm1
 1af:	c5 d9 db 74 07 01    	vpand  0x1(%rdi,%rax,1),%xmm4,%xmm6
 1b5:	c5 d9 db 7f 02       	vpand  0x2(%rdi),%xmm4,%xmm7
 1ba:	c5 99 71 d1 02       	vpsrlw $0x2,%xmm1,%xmm12
 1bf:	c5 c9 fd f7          	vpaddw %xmm7,%xmm6,%xmm6
 1c3:	c5 d9 db 7c 37 01    	vpand  0x1(%rdi,%rsi,1),%xmm4,%xmm7
 1c9:	c4 e2 7d 33 cf       	vpmovzxwd %xmm7,%ymm1
 1ce:	c5 fd 7f 8c 24 c0 00 	vmovdqa %ymm1,0xc0(%rsp)
 1d5:	00 00 
 1d7:	c5 a9 fd ff          	vpaddw %xmm7,%xmm10,%xmm7
 1db:	c5 c1 fd f6          	vpaddw %xmm6,%xmm7,%xmm6
 1df:	c5 c9 71 d6 02       	vpsrlw $0x2,%xmm6,%xmm6
 1e4:	c5 7d 7f bc 24 e0 00 	vmovdqa %ymm15,0xe0(%rsp)
 1eb:	00 00 
 1ed:	c5 7d 7f 8c 24 a0 00 	vmovdqa %ymm9,0xa0(%rsp)
 1f4:	00 00 
 1f6:	c5 7d 7f 8c 24 80 00 	vmovdqa %ymm9,0x80(%rsp)
 1fd:	00 00 
 1ff:	c5 d9 db 4c 37 ff    	vpand  -0x1(%rdi,%rsi,1),%xmm4,%xmm1
 205:	c4 62 7d 33 ce       	vpmovzxwd %xmm6,%ymm9
 20a:	c5 d9 db 34 77       	vpand  (%rdi,%rsi,2),%xmm4,%xmm6
 20f:	c5 f1 fd ce          	vpaddw %xmm6,%xmm1,%xmm1
 213:	c5 c1 fd c9          	vpaddw %xmm1,%xmm7,%xmm1
 217:	c5 f1 71 d1 02       	vpsrlw $0x2,%xmm1,%xmm1
 21c:	c5 d9 db 74 77 ff    	vpand  -0x1(%rdi,%rsi,2),%xmm4,%xmm6
 222:	c4 e2 7d 33 c9       	vpmovzxwd %xmm1,%ymm1
 227:	c5 fd 7f 0c 24       	vmovdqa %ymm1,(%rsp)
 22c:	c5 d9 db 4c 77 01    	vpand  0x1(%rdi,%rsi,2),%xmm4,%xmm1
 232:	c5 c9 fd e1          	vpaddw %xmm1,%xmm6,%xmm4
 236:	c5 d1 fd e4          	vpaddw %xmm4,%xmm5,%xmm4
 23a:	c5 d9 71 d4 02       	vpsrlw $0x2,%xmm4,%xmm4
 23f:	c4 e2 7d 33 e4       	vpmovzxwd %xmm4,%ymm4
 244:	c5 fd 7f 64 24 40    	vmovdqa %ymm4,0x40(%rsp)
 24a:	c5 f9 fd c2          	vpaddw %xmm2,%xmm0,%xmm0
 24e:	c5 f9 71 d0 01       	vpsrlw $0x1,%xmm0,%xmm0
 253:	c4 62 7d 33 f0       	vpmovzxwd %xmm0,%ymm14
 258:	c5 7d 7f 74 24 60    	vmovdqa %ymm14,0x60(%rsp)
 25e:	c5 f1 fd c3          	vpaddw %xmm3,%xmm1,%xmm0
 262:	c5 f9 71 d0 01       	vpsrlw $0x1,%xmm0,%xmm0
 267:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
 26c:	c5 fd 7f 44 24 20    	vmovdqa %ymm0,0x20(%rsp)
 272:	c4 c2 7d 33 e0       	vpmovzxwd %xmm8,%ymm4
 277:	c4 c2 7d 33 cc       	vpmovzxwd %xmm12,%ymm1
 27c:	c4 c2 7d 33 da       	vpmovzxwd %xmm10,%ymm3
 281:	41 83 f8 03          	cmp    $0x3,%r8d
 285:	74 09                	je     290 <candidate_block+0x290>
 287:	45 85 c0             	test   %r8d,%r8d
 28a:	0f 85 75 01 00 00    	jne    405 <candidate_block+0x405>
 290:	c4 e2 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm2        # 299 <candidate_block+0x299>
 297:	00 00 
 299:	c4 e2 25 40 ea       	vpmulld %ymm2,%ymm11,%ymm5
 29e:	c4 e2 7d 58 05 00 00 	vpbroadcastd 0x0(%rip),%ymm0        # 2a7 <candidate_block+0x2a7>
 2a5:	00 00 
 2a7:	c4 e2 65 40 d8       	vpmulld %ymm0,%ymm3,%ymm3
 2ac:	c5 d5 fe eb          	vpaddd %ymm3,%ymm5,%ymm5
 2b0:	c4 e2 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm3        # 2b9 <candidate_block+0x2b9>
 2b7:	00 00 
 2b9:	c4 e2 7d 58 35 00 00 	vpbroadcastd 0x0(%rip),%ymm6        # 2c2 <candidate_block+0x2c2>
 2c0:	00 00 
 2c2:	c4 e2 5d 40 e3       	vpmulld %ymm3,%ymm4,%ymm4
 2c7:	c5 dd fe e6          	vpaddd %ymm6,%ymm4,%ymm4
 2cb:	c5 d5 fe e4          	vpaddd %ymm4,%ymm5,%ymm4
 2cf:	c5 dd 72 d4 08       	vpsrld $0x8,%ymm4,%ymm4
 2d4:	c4 e2 7d 58 3d 00 00 	vpbroadcastd 0x0(%rip),%ymm7        # 2dd <candidate_block+0x2dd>
 2db:	00 00 
 2dd:	c4 62 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm10        # 2e6 <candidate_block+0x2e6>
 2e4:	00 00 
 2e6:	c5 dd db e7          	vpand  %ymm7,%ymm4,%ymm4
 2ea:	c4 c2 5d 39 e2       	vpminsd %ymm10,%ymm4,%ymm4
 2ef:	c4 62 7d 58 05 00 00 	vpbroadcastd 0x0(%rip),%ymm8        # 2f8 <candidate_block+0x2f8>
 2f6:	00 00 
 2f8:	c4 c2 5d 40 e0       	vpmulld %ymm8,%ymm4,%ymm4
 2fd:	c4 62 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm11        # 306 <candidate_block+0x306>
 304:	00 00 
 306:	c5 a5 fe e4          	vpaddd %ymm4,%ymm11,%ymm4
 30a:	c5 dd 72 e4 0e       	vpsrad $0xe,%ymm4,%ymm4
 30f:	c4 62 7d 58 25 00 00 	vpbroadcastd 0x0(%rip),%ymm12        # 318 <candidate_block+0x318>
 316:	00 00 
 318:	c5 9d fe e4          	vpaddd %ymm4,%ymm12,%ymm4
 31c:	c5 dd 72 e4 07       	vpsrad $0x7,%ymm4,%ymm4
 321:	c4 62 7d 58 2d 00 00 	vpbroadcastd 0x0(%rip),%ymm13        # 32a <candidate_block+0x32a>
 328:	00 00 
 32a:	c4 c2 5d 39 e5       	vpminsd %ymm13,%ymm4,%ymm4
 32f:	c4 41 09 ef f6       	vpxor  %xmm14,%xmm14,%xmm14
 334:	c4 c2 5d 3d e6       	vpmaxsd %ymm14,%ymm4,%ymm4
 339:	c4 e2 05 40 ea       	vpmulld %ymm2,%ymm15,%ymm5
 33e:	c4 62 35 40 c8       	vpmulld %ymm0,%ymm9,%ymm9
 343:	c5 b5 fe ed          	vpaddd %ymm5,%ymm9,%ymm5
 347:	c4 e2 75 40 cb       	vpmulld %ymm3,%ymm1,%ymm1
 34c:	c5 f5 fe ce          	vpaddd %ymm6,%ymm1,%ymm1
 350:	c5 d5 fe c9          	vpaddd %ymm1,%ymm5,%ymm1
 354:	c5 f5 72 d1 08       	vpsrld $0x8,%ymm1,%ymm1
 359:	c5 f5 db cf          	vpand  %ymm7,%ymm1,%ymm1
 35d:	c4 c2 75 39 ca       	vpminsd %ymm10,%ymm1,%ymm1
 362:	c4 c2 75 40 c8       	vpmulld %ymm8,%ymm1,%ymm1
 367:	c5 a5 fe c9          	vpaddd %ymm1,%ymm11,%ymm1
 36b:	c5 f5 72 e1 0e       	vpsrad $0xe,%ymm1,%ymm1
 370:	c5 9d fe c9          	vpaddd %ymm1,%ymm12,%ymm1
 374:	c5 f5 72 e1 07       	vpsrad $0x7,%ymm1,%ymm1
 379:	c4 c2 75 39 cd       	vpminsd %ymm13,%ymm1,%ymm1
 37e:	c4 c2 75 3d ce       	vpmaxsd %ymm14,%ymm1,%ymm1
 383:	c5 fd 6f 2d 00 00 00 	vmovdqa 0x0(%rip),%ymm5        # 38b <candidate_block+0x38b>
 38a:	00 
 38b:	c4 e2 75 00 cd       	vpshufb %ymm5,%ymm1,%ymm1
 390:	c4 e2 5d 00 e5       	vpshufb %ymm5,%ymm4,%ymm4
 395:	c5 dd 60 c9          	vpunpcklbw %ymm1,%ymm4,%ymm1
 399:	c4 e3 fd 00 c9 e8    	vpermq $0xe8,%ymm1,%ymm1
 39f:	c5 fa 7f 0a          	vmovdqu %xmm1,(%rdx)
 3a3:	c4 e2 6d 40 4c 24 40 	vpmulld 0x40(%rsp),%ymm2,%ymm1
 3aa:	c4 e2 65 40 94 24 80 	vpmulld 0x80(%rsp),%ymm3,%ymm2
 3b1:	00 00 00 
 3b4:	c4 e2 7d 40 04 24    	vpmulld (%rsp),%ymm0,%ymm0
 3ba:	c5 f5 fe ca          	vpaddd %ymm2,%ymm1,%ymm1
 3be:	c5 f5 fe ce          	vpaddd %ymm6,%ymm1,%ymm1
 3c2:	c5 fd fe c1          	vpaddd %ymm1,%ymm0,%ymm0
 3c6:	c5 fd 72 d0 08       	vpsrld $0x8,%ymm0,%ymm0
 3cb:	c5 fd db c7          	vpand  %ymm7,%ymm0,%ymm0
 3cf:	c4 c2 7d 39 c2       	vpminsd %ymm10,%ymm0,%ymm0
 3d4:	c4 c2 7d 40 c0       	vpmulld %ymm8,%ymm0,%ymm0
 3d9:	c5 a5 fe c0          	vpaddd %ymm0,%ymm11,%ymm0
 3dd:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 3e2:	c5 9d fe c0          	vpaddd %ymm0,%ymm12,%ymm0
 3e6:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 3eb:	c4 c2 7d 39 c5       	vpminsd %ymm13,%ymm0,%ymm0
 3f0:	c4 c2 7d 3d c6       	vpmaxsd %ymm14,%ymm0,%ymm0
 3f5:	48 8d 44 24 60       	lea    0x60(%rsp),%rax
 3fa:	c5 7d 6f 74 24 20    	vmovdqa 0x20(%rsp),%ymm14
 400:	e9 90 01 00 00       	jmp    595 <candidate_block+0x595>
 405:	c4 e2 7d 58 05 00 00 	vpbroadcastd 0x0(%rip),%ymm0        # 40e <candidate_block+0x40e>
 40c:	00 00 
 40e:	c4 e2 5d 40 d0       	vpmulld %ymm0,%ymm4,%ymm2
 413:	c4 e2 7d 58 2d 00 00 	vpbroadcastd 0x0(%rip),%ymm5        # 41c <candidate_block+0x41c>
 41a:	00 00 
 41c:	c4 e2 7d 58 35 00 00 	vpbroadcastd 0x0(%rip),%ymm6        # 425 <candidate_block+0x425>
 423:	00 00 
 425:	c4 e2 65 40 dd       	vpmulld %ymm5,%ymm3,%ymm3
 42a:	c4 e2 4d 40 a4 24 00 	vpmulld 0x100(%rsp),%ymm6,%ymm4
 431:	01 00 00 
 434:	c5 e5 fe dc          	vpaddd %ymm4,%ymm3,%ymm3
 438:	c4 e2 7d 58 3d 00 00 	vpbroadcastd 0x0(%rip),%ymm7        # 441 <candidate_block+0x441>
 43f:	00 00 
 441:	c5 e5 fe df          	vpaddd %ymm7,%ymm3,%ymm3
 445:	c5 ed fe d3          	vpaddd %ymm3,%ymm2,%ymm2
 449:	c5 ed 72 d2 08       	vpsrld $0x8,%ymm2,%ymm2
 44e:	c4 62 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm10        # 457 <candidate_block+0x457>
 455:	00 00 
 457:	c5 ad db d2          	vpand  %ymm2,%ymm10,%ymm2
 45b:	c4 62 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm11        # 464 <candidate_block+0x464>
 462:	00 00 
 464:	c4 62 7d 58 25 00 00 	vpbroadcastd 0x0(%rip),%ymm12        # 46d <candidate_block+0x46d>
 46b:	00 00 
 46d:	c4 c2 6d 39 d3       	vpminsd %ymm11,%ymm2,%ymm2
 472:	c4 c2 6d 40 d4       	vpmulld %ymm12,%ymm2,%ymm2
 477:	c4 62 7d 58 2d 00 00 	vpbroadcastd 0x0(%rip),%ymm13        # 480 <candidate_block+0x480>
 47e:	00 00 
 480:	c5 95 fe d2          	vpaddd %ymm2,%ymm13,%ymm2
 484:	c5 ed 72 e2 0e       	vpsrad $0xe,%ymm2,%ymm2
 489:	c4 e2 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm3        # 492 <candidate_block+0x492>
 490:	00 00 
 492:	c5 ed fe d3          	vpaddd %ymm3,%ymm2,%ymm2
 496:	c5 ed 72 e2 07       	vpsrad $0x7,%ymm2,%ymm2
 49b:	c4 62 7d 58 3d 00 00 	vpbroadcastd 0x0(%rip),%ymm15        # 4a4 <candidate_block+0x4a4>
 4a2:	00 00 
 4a4:	c4 c2 6d 39 d7       	vpminsd %ymm15,%ymm2,%ymm2
 4a9:	c4 41 39 ef c0       	vpxor  %xmm8,%xmm8,%xmm8
 4ae:	c4 c2 6d 3d d0       	vpmaxsd %ymm8,%ymm2,%ymm2
 4b3:	c4 e2 75 40 c8       	vpmulld %ymm0,%ymm1,%ymm1
 4b8:	c4 e2 35 40 e5       	vpmulld %ymm5,%ymm9,%ymm4
 4bd:	c5 f5 fe cc          	vpaddd %ymm4,%ymm1,%ymm1
 4c1:	c4 e2 4d 40 a4 24 e0 	vpmulld 0xe0(%rsp),%ymm6,%ymm4
 4c8:	00 00 00 
 4cb:	c5 dd fe e7          	vpaddd %ymm7,%ymm4,%ymm4
 4cf:	c5 f5 fe cc          	vpaddd %ymm4,%ymm1,%ymm1
 4d3:	c5 f5 72 d1 08       	vpsrld $0x8,%ymm1,%ymm1
 4d8:	c5 ad db c9          	vpand  %ymm1,%ymm10,%ymm1
 4dc:	c4 c2 75 39 cb       	vpminsd %ymm11,%ymm1,%ymm1
 4e1:	c4 c2 75 40 cc       	vpmulld %ymm12,%ymm1,%ymm1
 4e6:	c5 95 fe c9          	vpaddd %ymm1,%ymm13,%ymm1
 4ea:	c5 f5 72 e1 0e       	vpsrad $0xe,%ymm1,%ymm1
 4ef:	c5 f5 fe cb          	vpaddd %ymm3,%ymm1,%ymm1
 4f3:	c5 f5 72 e1 07       	vpsrad $0x7,%ymm1,%ymm1
 4f8:	c4 c2 75 39 cf       	vpminsd %ymm15,%ymm1,%ymm1
 4fd:	c4 c2 75 3d c8       	vpmaxsd %ymm8,%ymm1,%ymm1
 502:	c5 fd 6f 25 00 00 00 	vmovdqa 0x0(%rip),%ymm4        # 50a <candidate_block+0x50a>
 509:	00 
 50a:	c4 e2 75 00 cc       	vpshufb %ymm4,%ymm1,%ymm1
 50f:	c4 e2 6d 00 d4       	vpshufb %ymm4,%ymm2,%ymm2
 514:	c5 ed 60 c9          	vpunpcklbw %ymm1,%ymm2,%ymm1
 518:	c4 e3 fd 00 c9 e8    	vpermq $0xe8,%ymm1,%ymm1
 51e:	c5 fa 7f 0a          	vmovdqu %xmm1,(%rdx)
 522:	41 83 f8 03          	cmp    $0x3,%r8d
 526:	48 8d 84 24 80 00 00 	lea    0x80(%rsp),%rax
 52d:	00 
 52e:	48 8d 74 24 40       	lea    0x40(%rsp),%rsi
 533:	48 0f 44 f0          	cmove  %rax,%rsi
 537:	c4 e2 7d 40 84 24 a0 	vpmulld 0xa0(%rsp),%ymm0,%ymm0
 53e:	00 00 00 
 541:	c4 e2 55 40 0c 24    	vpmulld (%rsp),%ymm5,%ymm1
 547:	c4 e2 4d 40 16       	vpmulld (%rsi),%ymm6,%ymm2
 54c:	c5 fd fe c2          	vpaddd %ymm2,%ymm0,%ymm0
 550:	c5 fd fe c7          	vpaddd %ymm7,%ymm0,%ymm0
 554:	c5 f5 fe c0          	vpaddd %ymm0,%ymm1,%ymm0
 558:	c5 fd 72 d0 08       	vpsrld $0x8,%ymm0,%ymm0
 55d:	c5 ad db c0          	vpand  %ymm0,%ymm10,%ymm0
 561:	c4 c2 7d 39 c3       	vpminsd %ymm11,%ymm0,%ymm0
 566:	c4 c2 7d 40 c4       	vpmulld %ymm12,%ymm0,%ymm0
 56b:	c5 95 fe c0          	vpaddd %ymm0,%ymm13,%ymm0
 56f:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 574:	c5 fd fe c3          	vpaddd %ymm3,%ymm0,%ymm0
 578:	c5 fd 72 e0 07       	vpsrad $0x7,%ymm0,%ymm0
 57d:	c4 c2 7d 39 c7       	vpminsd %ymm15,%ymm0,%ymm0
 582:	c4 c2 7d 3d c0       	vpmaxsd %ymm8,%ymm0,%ymm0
 587:	48 8d 74 24 60       	lea    0x60(%rsp),%rsi
 58c:	48 8d 44 24 20       	lea    0x20(%rsp),%rax
 591:	48 0f 44 c6          	cmove  %rsi,%rax
 595:	c4 e2 7d 58 0d 00 00 	vpbroadcastd 0x0(%rip),%ymm1        # 59e <candidate_block+0x59e>
 59c:	00 00 
 59e:	c4 e2 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm2        # 5a7 <candidate_block+0x5a7>
 5a5:	00 00 
 5a7:	c4 e2 0d 40 c9       	vpmulld %ymm1,%ymm14,%ymm1
 5ac:	c4 e2 6d 40 94 24 c0 	vpmulld 0xc0(%rsp),%ymm2,%ymm2
 5b3:	00 00 00 
 5b6:	c4 e2 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm3        # 5bf <candidate_block+0x5bf>
 5bd:	00 00 
 5bf:	c4 e2 65 40 18       	vpmulld (%rax),%ymm3,%ymm3
 5c4:	c5 f5 fe cb          	vpaddd %ymm3,%ymm1,%ymm1
 5c8:	c5 ed fe c9          	vpaddd %ymm1,%ymm2,%ymm1
 5cc:	c4 e2 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm2        # 5d5 <candidate_block+0x5d5>
 5d3:	00 00 
 5d5:	c5 f5 fe ca          	vpaddd %ymm2,%ymm1,%ymm1
 5d9:	c5 f5 72 d1 08       	vpsrld $0x8,%ymm1,%ymm1
 5de:	c4 e2 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm2        # 5e7 <candidate_block+0x5e7>
 5e5:	00 00 
 5e7:	c4 e2 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm3        # 5f0 <candidate_block+0x5f0>
 5ee:	00 00 
 5f0:	c5 f5 db ca          	vpand  %ymm2,%ymm1,%ymm1
 5f4:	c4 e2 75 39 cb       	vpminsd %ymm3,%ymm1,%ymm1
 5f9:	c4 e2 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm2        # 602 <candidate_block+0x602>
 600:	00 00 
 602:	c4 e2 75 40 ca       	vpmulld %ymm2,%ymm1,%ymm1
 607:	c4 e2 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm2        # 610 <candidate_block+0x610>
 60e:	00 00 
 610:	c5 f5 fe ca          	vpaddd %ymm2,%ymm1,%ymm1
 614:	c5 f5 72 e1 0e       	vpsrad $0xe,%ymm1,%ymm1
 619:	c4 e2 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm2        # 622 <candidate_block+0x622>
 620:	00 00 
 622:	c5 f5 fe ca          	vpaddd %ymm2,%ymm1,%ymm1
 626:	c5 f5 72 e1 07       	vpsrad $0x7,%ymm1,%ymm1
 62b:	c4 e2 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm2        # 634 <candidate_block+0x634>
 632:	00 00 
 634:	c4 e2 75 39 ca       	vpminsd %ymm2,%ymm1,%ymm1
 639:	c5 e9 ef d2          	vpxor  %xmm2,%xmm2,%xmm2
 63d:	c4 e2 75 3d ca       	vpmaxsd %ymm2,%ymm1,%ymm1
 642:	c5 fd 6f 15 00 00 00 	vmovdqa 0x0(%rip),%ymm2        # 64a <candidate_block+0x64a>
 649:	00 
 64a:	c4 e2 75 00 ca       	vpshufb %ymm2,%ymm1,%ymm1
 64f:	c4 e2 7d 00 c2       	vpshufb %ymm2,%ymm0,%ymm0
 654:	c5 fd 60 c1          	vpunpcklbw %ymm1,%ymm0,%ymm0
 658:	c4 e3 fd 00 c0 e8    	vpermq $0xe8,%ymm0,%ymm0
 65e:	c5 fa 7f 04 0a       	vmovdqu %xmm0,(%rdx,%rcx,1)
 663:	48 89 ec             	mov    %rbp,%rsp
 666:	5d                   	pop    %rbp
 667:	c5 f8 77             	vzeroupper
 66a:	c3                   	ret
