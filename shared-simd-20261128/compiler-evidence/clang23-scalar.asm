
/home/kushal/Documents/Codex/2026-11-08/i/outputs/bayer-gray/middle-ground/clang23-scalar.o:     file format elf64-x86-64


Disassembly of section .text:

0000000000000000 <candidate_block>:
   0:	55                   	push   %rbp
   1:	48 89 e5             	mov    %rsp,%rbp
   4:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
   8:	48 81 ec 40 01 00 00 	sub    $0x140,%rsp
   f:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  16:	00 00 
  18:	48 89 84 24 28 01 00 	mov    %rax,0x128(%rsp)
  1f:	00 
  20:	48 89 f0             	mov    %rsi,%rax
  23:	48 f7 d8             	neg    %rax
  26:	41 83 f8 01          	cmp    $0x1,%r8d
  2a:	0f 8f 6c 01 00 00    	jg     19c <candidate_block+0x19c>
  30:	c4 e2 79 79 1d 00 00 	vpbroadcastw 0x0(%rip),%xmm3        # 39 <candidate_block+0x39>
  37:	00 00 
  39:	c5 e1 db 4c 07 ff    	vpand  -0x1(%rdi,%rax,1),%xmm3,%xmm1
  3f:	c5 7a 6f 4c 07 01    	vmovdqu 0x1(%rdi,%rax,1),%xmm9
  45:	c5 b1 db d3          	vpand  %xmm3,%xmm9,%xmm2
  49:	c5 fa 6f 44 37 ff    	vmovdqu -0x1(%rdi,%rsi,1),%xmm0
  4f:	c5 fa 6f 64 37 01    	vmovdqu 0x1(%rdi,%rsi,1),%xmm4
  55:	c5 f9 db eb          	vpand  %xmm3,%xmm0,%xmm5
  59:	c5 f1 fd cd          	vpaddw %xmm5,%xmm1,%xmm1
  5d:	c5 d9 db f3          	vpand  %xmm3,%xmm4,%xmm6
  61:	c5 c9 fd d2          	vpaddw %xmm2,%xmm6,%xmm2
  65:	c5 e1 db 3c 07       	vpand  (%rdi,%rax,1),%xmm3,%xmm7
  6a:	c5 61 db 47 ff       	vpand  -0x1(%rdi),%xmm3,%xmm8
  6f:	c5 e9 fd e9          	vpaddw %xmm1,%xmm2,%xmm5
  73:	c5 b9 fd ff          	vpaddw %xmm7,%xmm8,%xmm7
  77:	c5 61 db 47 01       	vpand  0x1(%rdi),%xmm3,%xmm8
  7c:	c4 c2 7d 33 d0       	vpmovzxwd %xmm8,%ymm2
  81:	c5 61 db 14 37       	vpand  (%rdi,%rsi,1),%xmm3,%xmm10
  86:	c4 c2 7d 33 ca       	vpmovzxwd %xmm10,%ymm1
  8b:	c4 41 39 fd c2       	vpaddw %xmm10,%xmm8,%xmm8
  90:	c5 b9 fd ff          	vpaddw %xmm7,%xmm8,%xmm7
  94:	c5 7a 6f 07          	vmovdqu (%rdi),%xmm8
  98:	c5 31 db d4          	vpand  %xmm4,%xmm9,%xmm10
  9c:	c5 31 ef cc          	vpxor  %xmm4,%xmm9,%xmm9
  a0:	c4 c1 31 71 d1 01    	vpsrlw $0x1,%xmm9,%xmm9
  a6:	c5 79 6f 25 00 00 00 	vmovdqa 0x0(%rip),%xmm12        # ae <candidate_block+0xae>
  ad:	00 
  ae:	c4 41 31 db cc       	vpand  %xmm12,%xmm9,%xmm9
  b3:	c4 41 29 fc d9       	vpaddb %xmm9,%xmm10,%xmm11
  b8:	c5 61 db 4f 02       	vpand  0x2(%rdi),%xmm3,%xmm9
  bd:	c5 59 db d0          	vpand  %xmm0,%xmm4,%xmm10
  c1:	c5 d9 ef c0          	vpxor  %xmm0,%xmm4,%xmm0
  c5:	c5 f9 71 d0 01       	vpsrlw $0x1,%xmm0,%xmm0
  ca:	c5 99 db c0          	vpand  %xmm0,%xmm12,%xmm0
  ce:	c5 a9 fc c0          	vpaddb %xmm0,%xmm10,%xmm0
  d2:	c5 fa 7e 25 00 00 00 	vmovq  0x0(%rip),%xmm4        # da <candidate_block+0xda>
  d9:	00 
  da:	c4 e2 79 00 c4       	vpshufb %xmm4,%xmm0,%xmm0
  df:	c4 e2 7d 31 c0       	vpmovzxbd %xmm0,%ymm0
  e4:	c5 fd 7f 04 24       	vmovdqa %ymm0,(%rsp)
  e9:	c5 fd 7f 84 24 e0 00 	vmovdqa %ymm0,0xe0(%rsp)
  f0:	00 00 
  f2:	c5 7a 6f 14 77       	vmovdqu (%rdi,%rsi,2),%xmm10
  f7:	c4 41 29 ef e8       	vpxor  %xmm8,%xmm10,%xmm13
  fc:	c4 c1 11 71 d5 01    	vpsrlw $0x1,%xmm13,%xmm13
 102:	c4 41 11 db e4       	vpand  %xmm12,%xmm13,%xmm12
 107:	c4 41 29 db e8       	vpand  %xmm8,%xmm10,%xmm13
 10c:	c4 41 11 fc e4       	vpaddb %xmm12,%xmm13,%xmm12
 111:	c4 e2 19 00 e4       	vpshufb %xmm4,%xmm12,%xmm4
 116:	c4 e2 7d 31 e4       	vpmovzxbd %xmm4,%ymm4
 11b:	c5 fd 7f 64 24 60    	vmovdqa %ymm4,0x60(%rsp)
 121:	c5 61 db 64 37 02    	vpand  0x2(%rdi,%rsi,1),%xmm3,%xmm12
 127:	c4 42 7d 33 e4       	vpmovzxwd %xmm12,%ymm12
 12c:	c5 61 db 6c 77 01    	vpand  0x1(%rdi,%rsi,2),%xmm3,%xmm13
 132:	c4 42 7d 33 ed       	vpmovzxwd %xmm13,%ymm13
 137:	c4 41 1d fe e5       	vpaddd %ymm13,%ymm12,%ymm12
 13c:	c5 75 fe ea          	vpaddd %ymm2,%ymm1,%ymm13
 140:	c4 41 15 fe e4       	vpaddd %ymm12,%ymm13,%ymm12
 145:	c5 39 db eb          	vpand  %xmm3,%xmm8,%xmm13
 149:	c5 29 db c3          	vpand  %xmm3,%xmm10,%xmm8
 14d:	c4 42 7d 33 c0       	vpmovzxwd %xmm8,%ymm8
 152:	c5 e1 db 5c 77 02    	vpand  0x2(%rdi,%rsi,2),%xmm3,%xmm3
 158:	c4 e2 7d 33 db       	vpmovzxwd %xmm3,%ymm3
 15d:	c5 bd fe db          	vpaddd %ymm3,%ymm8,%ymm3
 161:	c5 a9 71 d5 02       	vpsrlw $0x2,%xmm5,%xmm10
 166:	c5 b9 71 d7 02       	vpsrlw $0x2,%xmm7,%xmm8
 16b:	c4 c1 31 fd ed       	vpaddw %xmm13,%xmm9,%xmm5
 170:	c4 42 7d 33 cd       	vpmovzxwd %xmm13,%ymm9
 175:	c5 21 db 1d 00 00 00 	vpand  0x0(%rip),%xmm11,%xmm11        # 17d <candidate_block+0x17d>
 17c:	00 
 17d:	c4 e2 7d 33 ed       	vpmovzxwd %xmm5,%ymm5
 182:	c5 65 fe ed          	vpaddd %ymm5,%ymm3,%ymm13
 186:	c5 c5 72 d5 01       	vpsrld $0x1,%ymm5,%ymm7
 18b:	c4 c1 65 72 d4 02    	vpsrld $0x2,%ymm12,%ymm3
 191:	c4 c1 55 72 d5 02    	vpsrld $0x2,%ymm13,%ymm5
 197:	e9 73 01 00 00       	jmp    30f <candidate_block+0x30f>
 19c:	c4 e2 79 79 25 00 00 	vpbroadcastw 0x0(%rip),%xmm4        # 1a5 <candidate_block+0x1a5>
 1a3:	00 00 
 1a5:	c5 fa 6f 0c 07       	vmovdqu (%rdi,%rax,1),%xmm1
 1aa:	c5 f1 db ec          	vpand  %xmm4,%xmm1,%xmm5
 1ae:	c5 fa 6f 14 37       	vmovdqu (%rdi,%rsi,1),%xmm2
 1b3:	c5 fa 6f 5c 37 02    	vmovdqu 0x2(%rdi,%rsi,1),%xmm3
 1b9:	c5 e9 db f4          	vpand  %xmm4,%xmm2,%xmm6
 1bd:	c4 e2 7d 33 c6       	vpmovzxwd %xmm6,%ymm0
 1c2:	c5 49 fd d5          	vpaddw %xmm5,%xmm6,%xmm10
 1c6:	c5 e9 db e9          	vpand  %xmm1,%xmm2,%xmm5
 1ca:	c5 e9 ef c9          	vpxor  %xmm1,%xmm2,%xmm1
 1ce:	c5 c9 71 d1 01       	vpsrlw $0x1,%xmm1,%xmm6
 1d3:	c5 f9 6f 0d 00 00 00 	vmovdqa 0x0(%rip),%xmm1        # 1db <candidate_block+0x1db>
 1da:	00 
 1db:	c5 c9 db f1          	vpand  %xmm1,%xmm6,%xmm6
 1df:	c5 d1 fc ee          	vpaddb %xmm6,%xmm5,%xmm5
 1e3:	c5 59 db 07          	vpand  (%rdi),%xmm4,%xmm8
 1e7:	c5 fa 6f 77 ff       	vmovdqu -0x1(%rdi),%xmm6
 1ec:	c5 fa 6f 7f 01       	vmovdqu 0x1(%rdi),%xmm7
 1f1:	c5 41 db ce          	vpand  %xmm6,%xmm7,%xmm9
 1f5:	c5 41 ef de          	vpxor  %xmm6,%xmm7,%xmm11
 1f9:	c4 c1 21 71 d3 01    	vpsrlw $0x1,%xmm11,%xmm11
 1ff:	c5 21 db d9          	vpand  %xmm1,%xmm11,%xmm11
 203:	c4 41 31 fc cb       	vpaddb %xmm11,%xmm9,%xmm9
 208:	c5 59 db 5c 07 02    	vpand  0x2(%rdi,%rax,1),%xmm4,%xmm11
 20e:	c5 61 db e4          	vpand  %xmm4,%xmm3,%xmm12
 212:	c4 41 21 fd dc       	vpaddw %xmm12,%xmm11,%xmm11
 217:	c5 59 db 64 07 01    	vpand  0x1(%rdi,%rax,1),%xmm4,%xmm12
 21d:	c4 41 29 fd db       	vpaddw %xmm11,%xmm10,%xmm11
 222:	c5 59 db 57 02       	vpand  0x2(%rdi),%xmm4,%xmm10
 227:	c4 41 19 fd d2       	vpaddw %xmm10,%xmm12,%xmm10
 22c:	c5 59 db 64 37 01    	vpand  0x1(%rdi,%rsi,1),%xmm4,%xmm12
 232:	c4 41 19 fd f0       	vpaddw %xmm8,%xmm12,%xmm14
 237:	c5 fd 7f 04 24       	vmovdqa %ymm0,(%rsp)
 23c:	c5 fd 7f 84 24 e0 00 	vmovdqa %ymm0,0xe0(%rsp)
 243:	00 00 
 245:	c5 59 db 7c 37 ff    	vpand  -0x1(%rdi,%rsi,1),%xmm4,%xmm15
 24b:	c5 d9 db 04 77       	vpand  (%rdi,%rsi,2),%xmm4,%xmm0
 250:	c4 41 09 fd ea       	vpaddw %xmm10,%xmm14,%xmm13
 255:	c5 81 fd c0          	vpaddw %xmm0,%xmm15,%xmm0
 259:	c5 59 db 54 77 ff    	vpand  -0x1(%rdi,%rsi,2),%xmm4,%xmm10
 25f:	c5 09 fd f0          	vpaddw %xmm0,%xmm14,%xmm14
 263:	c5 fa 6f 44 77 01    	vmovdqu 0x1(%rdi,%rsi,2),%xmm0
 269:	c5 79 db fc          	vpand  %xmm4,%xmm0,%xmm15
 26d:	c4 41 29 fd d7       	vpaddw %xmm15,%xmm10,%xmm10
 272:	c5 c9 db f4          	vpand  %xmm4,%xmm6,%xmm6
 276:	c5 c1 db e4          	vpand  %xmm4,%xmm7,%xmm4
 27a:	c5 d9 fd f6          	vpaddw %xmm6,%xmm4,%xmm6
 27e:	c5 29 fd fe          	vpaddw %xmm6,%xmm10,%xmm15
 282:	c5 e1 db f2          	vpand  %xmm2,%xmm3,%xmm6
 286:	c5 e1 ef d2          	vpxor  %xmm2,%xmm3,%xmm2
 28a:	c5 e9 71 d2 01       	vpsrlw $0x1,%xmm2,%xmm2
 28f:	c5 e9 db d1          	vpand  %xmm1,%xmm2,%xmm2
 293:	c5 c9 fc d2          	vpaddb %xmm2,%xmm6,%xmm2
 297:	c5 f9 6f 1d 00 00 00 	vmovdqa 0x0(%rip),%xmm3        # 29f <candidate_block+0x29f>
 29e:	00 
 29f:	c5 51 db d3          	vpand  %xmm3,%xmm5,%xmm10
 2a3:	c5 e9 db f3          	vpand  %xmm3,%xmm2,%xmm6
 2a7:	c5 f9 db d7          	vpand  %xmm7,%xmm0,%xmm2
 2ab:	c5 f9 ef c7          	vpxor  %xmm7,%xmm0,%xmm0
 2af:	c5 f9 71 d0 01       	vpsrlw $0x1,%xmm0,%xmm0
 2b4:	c5 f9 db c1          	vpand  %xmm1,%xmm0,%xmm0
 2b8:	c5 e9 fc c0          	vpaddb %xmm0,%xmm2,%xmm0
 2bc:	c5 fa 7e 0d 00 00 00 	vmovq  0x0(%rip),%xmm1        # 2c4 <candidate_block+0x2c4>
 2c3:	00 
 2c4:	c4 e2 31 00 d1       	vpshufb %xmm1,%xmm9,%xmm2
 2c9:	c4 e2 79 00 c1       	vpshufb %xmm1,%xmm0,%xmm0
 2ce:	c4 e2 7d 33 fc       	vpmovzxwd %xmm4,%ymm7
 2d3:	c4 62 7d 31 ca       	vpmovzxbd %xmm2,%ymm9
 2d8:	c4 c1 21 71 d3 02    	vpsrlw $0x2,%xmm11,%xmm11
 2de:	c4 c2 7d 33 dc       	vpmovzxwd %xmm12,%ymm3
 2e3:	c4 c1 71 71 d5 02    	vpsrlw $0x2,%xmm13,%xmm1
 2e9:	c4 e2 7d 33 d1       	vpmovzxwd %xmm1,%ymm2
 2ee:	c4 c1 71 71 d6 02    	vpsrlw $0x2,%xmm14,%xmm1
 2f4:	c4 e2 7d 33 c9       	vpmovzxwd %xmm1,%ymm1
 2f9:	c4 c1 59 71 d7 02    	vpsrlw $0x2,%xmm15,%xmm4
 2ff:	c4 e2 7d 33 e4       	vpmovzxwd %xmm4,%ymm4
 304:	c5 fd 7f 64 24 60    	vmovdqa %ymm4,0x60(%rsp)
 30a:	c4 e2 7d 31 e8       	vpmovzxbd %xmm0,%ymm5
 30f:	c4 42 7d 33 ea       	vpmovzxwd %xmm10,%ymm13
 314:	c4 42 7d 33 d3       	vpmovzxwd %xmm11,%ymm10
 319:	c4 c2 7d 33 c0       	vpmovzxwd %xmm8,%ymm0
 31e:	c4 62 7d 33 e6       	vpmovzxwd %xmm6,%ymm12
 323:	c5 7d 7f a4 24 00 01 	vmovdqa %ymm12,0x100(%rsp)
 32a:	00 00 
 32c:	c5 fd 7f ac 24 80 00 	vmovdqa %ymm5,0x80(%rsp)
 333:	00 00 
 335:	c4 e2 7d 58 35 00 00 	vpbroadcastd 0x0(%rip),%ymm6        # 33e <candidate_block+0x33e>
 33c:	00 00 
 33e:	c4 62 7d 40 c6       	vpmulld %ymm6,%ymm0,%ymm8
 343:	41 83 f8 03          	cmp    $0x3,%r8d
 347:	74 05                	je     34e <candidate_block+0x34e>
 349:	45 85 c0             	test   %r8d,%r8d
 34c:	75 46                	jne    394 <candidate_block+0x394>
 34e:	c4 e2 7d 58 05 00 00 	vpbroadcastd 0x0(%rip),%ymm0        # 357 <candidate_block+0x357>
 355:	00 00 
 357:	c4 62 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm11        # 360 <candidate_block+0x360>
 35e:	00 00 
 360:	c4 e2 35 40 c0       	vpmulld %ymm0,%ymm9,%ymm0
 365:	c4 42 15 40 cb       	vpmulld %ymm11,%ymm13,%ymm9
 36a:	c5 bd fe c0          	vpaddd %ymm0,%ymm8,%ymm0
 36e:	c5 b5 fe c0          	vpaddd %ymm0,%ymm9,%ymm0
 372:	c4 62 7d 58 05 00 00 	vpbroadcastd 0x0(%rip),%ymm8        # 37b <candidate_block+0x37b>
 379:	00 00 
 37b:	c5 3d fe c8          	vpaddd %ymm0,%ymm8,%ymm9
 37f:	45 85 c0             	test   %r8d,%r8d
 382:	74 06                	je     38a <candidate_block+0x38a>
 384:	41 83 f8 03          	cmp    $0x3,%r8d
 388:	75 43                	jne    3cd <candidate_block+0x3cd>
 38a:	c5 7d 6f ef          	vmovdqa %ymm7,%ymm13
 38e:	c5 7d 7f d7          	vmovdqa %ymm10,%ymm7
 392:	eb 3d                	jmp    3d1 <candidate_block+0x3d1>
 394:	c4 e2 7d 58 05 00 00 	vpbroadcastd 0x0(%rip),%ymm0        # 39d <candidate_block+0x39d>
 39b:	00 00 
 39d:	c4 62 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm11        # 3a6 <candidate_block+0x3a6>
 3a4:	00 00 
 3a6:	c4 e2 15 40 c0       	vpmulld %ymm0,%ymm13,%ymm0
 3ab:	c4 42 35 40 cb       	vpmulld %ymm11,%ymm9,%ymm9
 3b0:	c4 62 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm11        # 3b9 <candidate_block+0x3b9>
 3b7:	00 00 
 3b9:	c4 41 3d fe c1       	vpaddd %ymm9,%ymm8,%ymm8
 3be:	c5 bd fe c0          	vpaddd %ymm0,%ymm8,%ymm0
 3c2:	c5 25 fe c8          	vpaddd %ymm0,%ymm11,%ymm9
 3c6:	c4 41 7d 6f ea       	vmovdqa %ymm10,%ymm13
 3cb:	eb 04                	jmp    3d1 <candidate_block+0x3d1>
 3cd:	c5 7d 6f ef          	vmovdqa %ymm7,%ymm13
 3d1:	c4 62 7d 58 05 00 00 	vpbroadcastd 0x0(%rip),%ymm8        # 3da <candidate_block+0x3da>
 3d8:	00 00 
 3da:	c4 c1 7d 72 d1 08    	vpsrld $0x8,%ymm9,%ymm0
 3e0:	c5 bd db c0          	vpand  %ymm0,%ymm8,%ymm0
 3e4:	c4 62 7d 58 0d 00 00 	vpbroadcastd 0x0(%rip),%ymm9        # 3ed <candidate_block+0x3ed>
 3eb:	00 00 
 3ed:	c4 c2 7d 40 c1       	vpmulld %ymm9,%ymm0,%ymm0
 3f2:	c4 62 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm10        # 3fb <candidate_block+0x3fb>
 3f9:	00 00 
 3fb:	c5 ad fe c0          	vpaddd %ymm0,%ymm10,%ymm0
 3ff:	c5 fd 72 d0 0e       	vpsrld $0xe,%ymm0,%ymm0
 404:	c4 62 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm11        # 40d <candidate_block+0x40d>
 40b:	00 00 
 40d:	c5 a5 fe c0          	vpaddd %ymm0,%ymm11,%ymm0
 411:	c5 fd 72 d0 07       	vpsrld $0x7,%ymm0,%ymm0
 416:	c4 62 7d 58 35 00 00 	vpbroadcastd 0x0(%rip),%ymm14        # 41f <candidate_block+0x41f>
 41d:	00 00 
 41f:	c4 42 15 40 ee       	vpmulld %ymm14,%ymm13,%ymm13
 424:	c4 e2 6d 40 d6       	vpmulld %ymm6,%ymm2,%ymm2
 429:	c5 95 fe d2          	vpaddd %ymm2,%ymm13,%ymm2
 42d:	c4 62 7d 58 2d 00 00 	vpbroadcastd 0x0(%rip),%ymm13        # 436 <candidate_block+0x436>
 434:	00 00 
 436:	c4 42 45 40 fd       	vpmulld %ymm13,%ymm7,%ymm15
 43b:	c4 e2 7d 58 3d 00 00 	vpbroadcastd 0x0(%rip),%ymm7        # 444 <candidate_block+0x444>
 442:	00 00 
 444:	c5 05 fe ff          	vpaddd %ymm7,%ymm15,%ymm15
 448:	c5 85 fe d2          	vpaddd %ymm2,%ymm15,%ymm2
 44c:	c5 ed 72 d2 08       	vpsrld $0x8,%ymm2,%ymm2
 451:	c5 bd db d2          	vpand  %ymm2,%ymm8,%ymm2
 455:	c4 c2 6d 40 d1       	vpmulld %ymm9,%ymm2,%ymm2
 45a:	c5 ad fe d2          	vpaddd %ymm2,%ymm10,%ymm2
 45e:	c5 ed 72 d2 0e       	vpsrld $0xe,%ymm2,%ymm2
 463:	c5 a5 fe d2          	vpaddd %ymm2,%ymm11,%ymm2
 467:	c5 85 72 d2 07       	vpsrld $0x7,%ymm2,%ymm15
 46c:	c4 e2 7d 58 15 00 00 	vpbroadcastd 0x0(%rip),%ymm2        # 475 <candidate_block+0x475>
 473:	00 00 
 475:	c4 62 05 00 fa       	vpshufb %ymm2,%ymm15,%ymm15
 47a:	c4 e2 7d 00 c2       	vpshufb %ymm2,%ymm0,%ymm0
 47f:	c4 c1 7d 60 c7       	vpunpcklbw %ymm15,%ymm0,%ymm0
 484:	c4 e3 fd 00 c0 e8    	vpermq $0xe8,%ymm0,%ymm0
 48a:	c5 fa 7f 02          	vmovdqu %xmm0,(%rdx)
 48e:	c4 e2 75 40 ce       	vpmulld %ymm6,%ymm1,%ymm1
 493:	41 83 f8 03          	cmp    $0x3,%r8d
 497:	74 09                	je     4a2 <candidate_block+0x4a2>
 499:	45 85 c0             	test   %r8d,%r8d
 49c:	0f 85 9b 00 00 00    	jne    53d <candidate_block+0x53d>
 4a2:	48 8d 84 24 e0 00 00 	lea    0xe0(%rsp),%rax
 4a9:	00 
 4aa:	c4 c2 5d 40 c6       	vpmulld %ymm14,%ymm4,%ymm0
 4af:	c4 e2 15 40 24 24    	vpmulld (%rsp),%ymm13,%ymm4
 4b5:	c5 fd fe c1          	vpaddd %ymm1,%ymm0,%ymm0
 4b9:	c5 dd fe cf          	vpaddd %ymm7,%ymm4,%ymm1
 4bd:	45 85 c0             	test   %r8d,%r8d
 4c0:	74 0b                	je     4cd <candidate_block+0x4cd>
 4c2:	41 83 f8 03          	cmp    $0x3,%r8d
 4c6:	74 05                	je     4cd <candidate_block+0x4cd>
 4c8:	48 8d 44 24 60       	lea    0x60(%rsp),%rax
 4cd:	c5 fd fe c1          	vpaddd %ymm1,%ymm0,%ymm0
 4d1:	c4 c2 55 40 ce       	vpmulld %ymm14,%ymm5,%ymm1
 4d6:	c4 e2 65 40 de       	vpmulld %ymm6,%ymm3,%ymm3
 4db:	c4 e2 15 40 60 20    	vpmulld 0x20(%rax),%ymm13,%ymm4
 4e1:	c5 e5 fe dc          	vpaddd %ymm4,%ymm3,%ymm3
 4e5:	c5 e5 fe df          	vpaddd %ymm7,%ymm3,%ymm3
 4e9:	c5 f5 fe cb          	vpaddd %ymm3,%ymm1,%ymm1
 4ed:	c5 f5 72 d1 08       	vpsrld $0x8,%ymm1,%ymm1
 4f2:	c4 e2 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm3        # 4fb <candidate_block+0x4fb>
 4f9:	00 00 
 4fb:	c4 e2 7d 58 25 00 00 	vpbroadcastd 0x0(%rip),%ymm4        # 504 <candidate_block+0x504>
 502:	00 00 
 504:	c5 f5 db cb          	vpand  %ymm3,%ymm1,%ymm1
 508:	c4 e2 75 3b cc       	vpminud %ymm4,%ymm1,%ymm1
 50d:	c4 c2 75 40 c9       	vpmulld %ymm9,%ymm1,%ymm1
 512:	c5 ad fe c9          	vpaddd %ymm1,%ymm10,%ymm1
 516:	c5 f5 72 e1 0e       	vpsrad $0xe,%ymm1,%ymm1
 51b:	c5 a5 fe c9          	vpaddd %ymm1,%ymm11,%ymm1
 51f:	c5 f5 72 e1 07       	vpsrad $0x7,%ymm1,%ymm1
 524:	c5 e1 ef db          	vpxor  %xmm3,%xmm3,%xmm3
 528:	c4 e2 75 3d cb       	vpmaxsd %ymm3,%ymm1,%ymm1
 52d:	c4 e2 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm3        # 536 <candidate_block+0x536>
 534:	00 00 
 536:	c4 e2 75 39 cb       	vpminsd %ymm3,%ymm1,%ymm1
 53b:	eb 52                	jmp    58f <candidate_block+0x58f>
 53d:	c4 e2 0d 40 04 24    	vpmulld (%rsp),%ymm14,%ymm0
 543:	c4 c2 5d 40 e5       	vpmulld %ymm13,%ymm4,%ymm4
 548:	c5 fd fe c1          	vpaddd %ymm1,%ymm0,%ymm0
 54c:	c5 dd fe cf          	vpaddd %ymm7,%ymm4,%ymm1
 550:	c5 fd fe c1          	vpaddd %ymm1,%ymm0,%ymm0
 554:	c4 c2 1d 40 ce       	vpmulld %ymm14,%ymm12,%ymm1
 559:	c4 e2 65 40 de       	vpmulld %ymm6,%ymm3,%ymm3
 55e:	c5 f5 fe cb          	vpaddd %ymm3,%ymm1,%ymm1
 562:	c4 c2 55 40 dd       	vpmulld %ymm13,%ymm5,%ymm3
 567:	c5 e5 fe df          	vpaddd %ymm7,%ymm3,%ymm3
 56b:	c5 f5 fe cb          	vpaddd %ymm3,%ymm1,%ymm1
 56f:	c5 f5 72 d1 08       	vpsrld $0x8,%ymm1,%ymm1
 574:	c5 bd db c9          	vpand  %ymm1,%ymm8,%ymm1
 578:	c4 c2 75 40 c9       	vpmulld %ymm9,%ymm1,%ymm1
 57d:	c5 ad fe c9          	vpaddd %ymm1,%ymm10,%ymm1
 581:	c5 f5 72 e1 0e       	vpsrad $0xe,%ymm1,%ymm1
 586:	c5 a5 fe c9          	vpaddd %ymm1,%ymm11,%ymm1
 58a:	c5 f5 72 d1 07       	vpsrld $0x7,%ymm1,%ymm1
 58f:	c5 fd 72 d0 08       	vpsrld $0x8,%ymm0,%ymm0
 594:	c5 bd db c0          	vpand  %ymm0,%ymm8,%ymm0
 598:	c4 c2 7d 40 c1       	vpmulld %ymm9,%ymm0,%ymm0
 59d:	c5 ad fe c0          	vpaddd %ymm0,%ymm10,%ymm0
 5a1:	c5 fd 72 d0 0e       	vpsrld $0xe,%ymm0,%ymm0
 5a6:	c5 a5 fe c0          	vpaddd %ymm0,%ymm11,%ymm0
 5aa:	c5 fd 72 d0 07       	vpsrld $0x7,%ymm0,%ymm0
 5af:	c4 e2 75 00 ca       	vpshufb %ymm2,%ymm1,%ymm1
 5b4:	c4 e2 7d 00 c2       	vpshufb %ymm2,%ymm0,%ymm0
 5b9:	c5 fd 60 c1          	vpunpcklbw %ymm1,%ymm0,%ymm0
 5bd:	c4 e3 fd 00 c0 e8    	vpermq $0xe8,%ymm0,%ymm0
 5c3:	c5 fa 7f 04 0a       	vmovdqu %xmm0,(%rdx,%rcx,1)
 5c8:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
 5cf:	00 00 
 5d1:	48 3b 84 24 28 01 00 	cmp    0x128(%rsp),%rax
 5d8:	00 
 5d9:	75 08                	jne    5e3 <candidate_block+0x5e3>
 5db:	48 89 ec             	mov    %rbp,%rsp
 5de:	5d                   	pop    %rbp
 5df:	c5 f8 77             	vzeroupper
 5e2:	c3                   	ret
 5e3:	c5 f8 77             	vzeroupper
 5e6:	e8 00 00 00 00       	call   5eb <.LCPI0_16+0x5bb>
