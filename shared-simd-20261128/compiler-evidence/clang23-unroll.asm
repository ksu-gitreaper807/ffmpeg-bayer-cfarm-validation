
/home/kushal/Documents/Codex/2026-11-08/i/outputs/bayer-gray/middle-ground/clang23-unroll.o:     file format elf64-x86-64


Disassembly of section .text:

0000000000000000 <candidate_block>:
   0:	48 89 f0             	mov    %rsi,%rax
   3:	48 f7 d8             	neg    %rax
   6:	41 83 f8 01          	cmp    $0x1,%r8d
   a:	0f 8f 51 01 00 00    	jg     161 <candidate_block+0x161>
  10:	c4 e2 79 79 15 00 00 	vpbroadcastw 0x0(%rip),%xmm2        # 19 <candidate_block+0x19>
  17:	00 00 
  19:	c5 e9 db 4c 07 ff    	vpand  -0x1(%rdi,%rax,1),%xmm2,%xmm1
  1f:	c5 fa 6f 6c 07 01    	vmovdqu 0x1(%rdi,%rax,1),%xmm5
  25:	c5 d1 db e2          	vpand  %xmm2,%xmm5,%xmm4
  29:	c5 fa 6f 44 37 ff    	vmovdqu -0x1(%rdi,%rsi,1),%xmm0
  2f:	c5 fa 6f 5c 37 01    	vmovdqu 0x1(%rdi,%rsi,1),%xmm3
  35:	c5 f9 db f2          	vpand  %xmm2,%xmm0,%xmm6
  39:	c5 f1 fd ce          	vpaddw %xmm6,%xmm1,%xmm1
  3d:	c5 e1 db f2          	vpand  %xmm2,%xmm3,%xmm6
  41:	c5 c9 fd e4          	vpaddw %xmm4,%xmm6,%xmm4
  45:	c5 d9 fd c9          	vpaddw %xmm1,%xmm4,%xmm1
  49:	c5 e9 db 24 07       	vpand  (%rdi,%rax,1),%xmm2,%xmm4
  4e:	c5 e9 db 7f ff       	vpand  -0x1(%rdi),%xmm2,%xmm7
  53:	c5 b9 71 d1 02       	vpsrlw $0x2,%xmm1,%xmm8
  58:	c5 c1 fd e4          	vpaddw %xmm4,%xmm7,%xmm4
  5c:	c5 e9 db 7f 01       	vpand  0x1(%rdi),%xmm2,%xmm7
  61:	c4 62 7d 33 d7       	vpmovzxwd %xmm7,%ymm10
  66:	c5 69 db 0c 37       	vpand  (%rdi,%rsi,1),%xmm2,%xmm9
  6b:	c4 c2 7d 33 c9       	vpmovzxwd %xmm9,%ymm1
  70:	c5 b1 fd ff          	vpaddw %xmm7,%xmm9,%xmm7
  74:	c5 d9 fd e7          	vpaddw %xmm7,%xmm4,%xmm4
  78:	c5 d9 71 d4 02       	vpsrlw $0x2,%xmm4,%xmm4
  7d:	c5 7a 6f 27          	vmovdqu (%rdi),%xmm12
  81:	c5 99 db fa          	vpand  %xmm2,%xmm12,%xmm7
  85:	c4 62 7d 33 cf       	vpmovzxwd %xmm7,%ymm9
  8a:	c5 61 db dd          	vpand  %xmm5,%xmm3,%xmm11
  8e:	c5 e1 ef ed          	vpxor  %xmm5,%xmm3,%xmm5
  92:	c5 d1 71 d5 01       	vpsrlw $0x1,%xmm5,%xmm5
  97:	c5 79 6f 2d 00 00 00 	vmovdqa 0x0(%rip),%xmm13        # 9f <candidate_block+0x9f>
  9e:	00 
  9f:	c5 91 db ed          	vpand  %xmm5,%xmm13,%xmm5
  a3:	c5 a1 fc ed          	vpaddb %xmm5,%xmm11,%xmm5
  a7:	c5 79 6f 35 00 00 00 	vmovdqa 0x0(%rip),%xmm14        # af <candidate_block+0xaf>
  ae:	00 
  af:	c5 09 db dd          	vpand  %xmm5,%xmm14,%xmm11
  b3:	c5 e9 db 6f 02       	vpand  0x2(%rdi),%xmm2,%xmm5
  b8:	c5 d1 fd ef          	vpaddw %xmm7,%xmm5,%xmm5
  bc:	c4 62 7d 33 fd       	vpmovzxwd %xmm5,%ymm15
  c1:	c4 c1 45 72 d7 01    	vpsrld $0x1,%ymm15,%ymm7
  c7:	c5 e1 db e8          	vpand  %xmm0,%xmm3,%xmm5
  cb:	c5 e1 ef c0          	vpxor  %xmm0,%xmm3,%xmm0
  cf:	c5 f9 71 d0 01       	vpsrlw $0x1,%xmm0,%xmm0
  d4:	c5 91 db c0          	vpand  %xmm0,%xmm13,%xmm0
  d8:	c5 d1 fc c0          	vpaddb %xmm0,%xmm5,%xmm0
  dc:	c5 89 db e8          	vpand  %xmm0,%xmm14,%xmm5
  e0:	c5 fa 6f 04 77       	vmovdqu (%rdi,%rsi,2),%xmm0
  e5:	c5 f9 db da          	vpand  %xmm2,%xmm0,%xmm3
  e9:	c4 62 7d 33 f3       	vpmovzxwd %xmm3,%ymm14
  ee:	c5 99 db d8          	vpand  %xmm0,%xmm12,%xmm3
  f2:	c5 99 ef c0          	vpxor  %xmm0,%xmm12,%xmm0
  f6:	c5 f9 71 d0 01       	vpsrlw $0x1,%xmm0,%xmm0
  fb:	c5 91 db c0          	vpand  %xmm0,%xmm13,%xmm0
  ff:	c5 e1 fc c0          	vpaddb %xmm0,%xmm3,%xmm0
 103:	c4 e2 79 00 05 00 00 	vpshufb 0x0(%rip),%xmm0,%xmm0        # 10c <candidate_block+0x10c>
 10a:	00 00 
 10c:	c4 e2 7d 31 c0       	vpmovzxbd %xmm0,%ymm0
 111:	c5 fe 7f 44 24 d8    	vmovdqu %ymm0,-0x28(%rsp)
 117:	c5 e9 db 44 37 02    	vpand  0x2(%rdi,%rsi,1),%xmm2,%xmm0
 11d:	c5 69 db 64 77 01    	vpand  0x1(%rdi,%rsi,2),%xmm2,%xmm12
 123:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
 128:	c4 42 7d 33 e4       	vpmovzxwd %xmm12,%ymm12
 12d:	c5 9d fe c0          	vpaddd %ymm0,%ymm12,%ymm0
 131:	c5 2d fe e1          	vpaddd %ymm1,%ymm10,%ymm12
 135:	c5 9d fe c0          	vpaddd %ymm0,%ymm12,%ymm0
 139:	c5 fd 72 d0 02       	vpsrld $0x2,%ymm0,%ymm0
 13e:	c5 fe 7f 44 24 a8    	vmovdqu %ymm0,-0x58(%rsp)
 144:	c5 e9 db 54 77 02    	vpand  0x2(%rdi,%rsi,2),%xmm2,%xmm2
 14a:	c4 e2 7d 33 d2       	vpmovzxwd %xmm2,%ymm2
 14f:	c5 8d fe d2          	vpaddd %ymm2,%ymm14,%ymm2
 153:	c5 85 fe d2          	vpaddd %ymm2,%ymm15,%ymm2
 157:	c5 ed 72 d2 02       	vpsrld $0x2,%ymm2,%ymm2
 15c:	e9 7d 01 00 00       	jmp    2de <candidate_block+0x2de>
 161:	c5 fa 6f 04 07       	vmovdqu (%rdi,%rax,1),%xmm0
 166:	c4 e2 79 79 1d 00 00 	vpbroadcastw 0x0(%rip),%xmm3        # 16f <candidate_block+0x16f>
 16d:	00 00 
 16f:	c5 f9 db e3          	vpand  %xmm3,%xmm0,%xmm4
 173:	c5 fa 6f 0c 37       	vmovdqu (%rdi,%rsi,1),%xmm1
 178:	c5 fa 6f 54 37 02    	vmovdqu 0x2(%rdi,%rsi,1),%xmm2
 17e:	c5 f1 db eb          	vpand  %xmm3,%xmm1,%xmm5
 182:	c5 f9 7f 6c 24 c8    	vmovdqa %xmm5,-0x38(%rsp)
 188:	c5 51 fd d4          	vpaddw %xmm4,%xmm5,%xmm10
 18c:	c5 f1 db f0          	vpand  %xmm0,%xmm1,%xmm6
 190:	c5 f1 ef c0          	vpxor  %xmm0,%xmm1,%xmm0
 194:	c5 d9 71 d0 01       	vpsrlw $0x1,%xmm0,%xmm4
 199:	c5 f9 6f 05 00 00 00 	vmovdqa 0x0(%rip),%xmm0        # 1a1 <candidate_block+0x1a1>
 1a0:	00 
 1a1:	c5 d9 db f8          	vpand  %xmm0,%xmm4,%xmm7
 1a5:	c5 e1 db 2f          	vpand  (%rdi),%xmm3,%xmm5
 1a9:	c5 c9 fc e7          	vpaddb %xmm7,%xmm6,%xmm4
 1ad:	c5 f9 7f 64 24 a8    	vmovdqa %xmm4,-0x58(%rsp)
 1b3:	c5 7a 6f 47 ff       	vmovdqu -0x1(%rdi),%xmm8
 1b8:	c5 fa 6f 7f 01       	vmovdqu 0x1(%rdi),%xmm7
 1bd:	c5 39 db cf          	vpand  %xmm7,%xmm8,%xmm9
 1c1:	c5 39 ef df          	vpxor  %xmm7,%xmm8,%xmm11
 1c5:	c4 c1 21 71 d3 01    	vpsrlw $0x1,%xmm11,%xmm11
 1cb:	c5 21 db d8          	vpand  %xmm0,%xmm11,%xmm11
 1cf:	c4 41 31 fc cb       	vpaddb %xmm11,%xmm9,%xmm9
 1d4:	c5 61 db 5c 07 02    	vpand  0x2(%rdi,%rax,1),%xmm3,%xmm11
 1da:	c5 69 db e3          	vpand  %xmm3,%xmm2,%xmm12
 1de:	c4 41 21 fd dc       	vpaddw %xmm12,%xmm11,%xmm11
 1e3:	c5 61 db 64 07 01    	vpand  0x1(%rdi,%rax,1),%xmm3,%xmm12
 1e9:	c5 61 db 6f 02       	vpand  0x2(%rdi),%xmm3,%xmm13
 1ee:	c4 41 29 fd d3       	vpaddw %xmm11,%xmm10,%xmm10
 1f3:	c4 41 19 fd dd       	vpaddw %xmm13,%xmm12,%xmm11
 1f8:	c5 61 db 64 37 01    	vpand  0x1(%rdi,%rsi,1),%xmm3,%xmm12
 1fe:	c5 19 fd f5          	vpaddw %xmm5,%xmm12,%xmm14
 202:	c4 41 09 fd eb       	vpaddw %xmm11,%xmm14,%xmm13
 207:	c5 61 db 5c 37 ff    	vpand  -0x1(%rdi,%rsi,1),%xmm3,%xmm11
 20d:	c5 61 db 3c 77       	vpand  (%rdi,%rsi,2),%xmm3,%xmm15
 212:	c4 41 21 fd df       	vpaddw %xmm15,%xmm11,%xmm11
 217:	c4 41 09 fd f3       	vpaddw %xmm11,%xmm14,%xmm14
 21c:	c5 61 db 5c 77 ff    	vpand  -0x1(%rdi,%rsi,2),%xmm3,%xmm11
 222:	c5 7a 6f 7c 77 01    	vmovdqu 0x1(%rdi,%rsi,2),%xmm15
 228:	c5 81 db f3          	vpand  %xmm3,%xmm15,%xmm6
 22c:	c5 a1 fd f6          	vpaddw %xmm6,%xmm11,%xmm6
 230:	c5 39 db c3          	vpand  %xmm3,%xmm8,%xmm8
 234:	c5 c1 db db          	vpand  %xmm3,%xmm7,%xmm3
 238:	c5 39 fd c3          	vpaddw %xmm3,%xmm8,%xmm8
 23c:	c5 b9 fd e6          	vpaddw %xmm6,%xmm8,%xmm4
 240:	c5 e9 db f1          	vpand  %xmm1,%xmm2,%xmm6
 244:	c5 e9 ef c9          	vpxor  %xmm1,%xmm2,%xmm1
 248:	c5 f1 71 d1 01       	vpsrlw $0x1,%xmm1,%xmm1
 24d:	c5 f1 db c8          	vpand  %xmm0,%xmm1,%xmm1
 251:	c5 c9 fc c9          	vpaddb %xmm1,%xmm6,%xmm1
 255:	c5 f9 6f 15 00 00 00 	vmovdqa 0x0(%rip),%xmm2        # 25d <candidate_block+0x25d>
 25c:	00 
 25d:	c5 69 db 44 24 a8    	vpand  -0x58(%rsp),%xmm2,%xmm8
 263:	c5 f1 db f2          	vpand  %xmm2,%xmm1,%xmm6
 267:	c5 81 db cf          	vpand  %xmm7,%xmm15,%xmm1
 26b:	c5 81 ef d7          	vpxor  %xmm7,%xmm15,%xmm2
 26f:	c5 e9 71 d2 01       	vpsrlw $0x1,%xmm2,%xmm2
 274:	c5 e9 db c0          	vpand  %xmm0,%xmm2,%xmm0
 278:	c5 f1 fc c0          	vpaddb %xmm0,%xmm1,%xmm0
 27c:	c5 fa 7e 0d 00 00 00 	vmovq  0x0(%rip),%xmm1        # 284 <candidate_block+0x284>
 283:	00 
 284:	c4 e2 31 00 d1       	vpshufb %xmm1,%xmm9,%xmm2
 289:	c4 62 79 00 f9       	vpshufb %xmm1,%xmm0,%xmm15
 28e:	c4 e2 7d 33 fb       	vpmovzxwd %xmm3,%ymm7
 293:	c4 62 7d 31 ca       	vpmovzxbd %xmm2,%ymm9
 298:	c4 c1 21 71 d2 02    	vpsrlw $0x2,%xmm10,%xmm11
 29e:	c4 c2 7d 33 c4       	vpmovzxwd %xmm12,%ymm0
 2a3:	c5 fe 7f 44 24 a8    	vmovdqu %ymm0,-0x58(%rsp)
 2a9:	c4 c1 71 71 d5 02    	vpsrlw $0x2,%xmm13,%xmm1
 2af:	c4 62 7d 33 d1       	vpmovzxwd %xmm1,%ymm10
 2b4:	c4 c1 71 71 d6 02    	vpsrlw $0x2,%xmm14,%xmm1
 2ba:	c4 e2 7d 33 c9       	vpmovzxwd %xmm1,%ymm1
 2bf:	c5 e9 71 d4 02       	vpsrlw $0x2,%xmm4,%xmm2
 2c4:	c5 f9 6f e5          	vmovdqa %xmm5,%xmm4
 2c8:	c5 f9 6f 6c 24 c8    	vmovdqa -0x38(%rsp),%xmm5
 2ce:	c4 e2 7d 33 c2       	vpmovzxwd %xmm2,%ymm0
 2d3:	c5 fe 7f 44 24 d8    	vmovdqu %ymm0,-0x28(%rsp)
 2d9:	c4 c2 7d 31 d7       	vpmovzxbd %xmm15,%ymm2
 2de:	c4 62 7d 33 ec       	vpmovzxwd %xmm4,%ymm13
 2e3:	c4 e2 7d 33 e6       	vpmovzxwd %xmm6,%ymm4
 2e8:	c4 42 7d 33 e0       	vpmovzxwd %xmm8,%ymm12
 2ed:	c4 42 7d 33 c3       	vpmovzxwd %xmm11,%ymm8
 2f2:	c4 e2 7d 58 35 00 00 	vpbroadcastd 0x0(%rip),%ymm6        # 2fb <candidate_block+0x2fb>
 2f9:	00 00 
 2fb:	c4 e2 7d 33 ed       	vpmovzxwd %xmm5,%ymm5
 300:	c4 62 15 40 ee       	vpmulld %ymm6,%ymm13,%ymm13
 305:	c4 62 2d 40 d6       	vpmulld %ymm6,%ymm10,%ymm10
 30a:	41 83 f8 03          	cmp    $0x3,%r8d
 30e:	74 09                	je     319 <candidate_block+0x319>
 310:	45 85 c0             	test   %r8d,%r8d
 313:	0f 85 fc 00 00 00    	jne    415 <candidate_block+0x415>
 319:	c4 62 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm11        # 322 <candidate_block+0x322>
 320:	00 00 
 322:	c4 42 35 40 f3       	vpmulld %ymm11,%ymm9,%ymm14
 327:	c4 62 7d 58 0d 00 00 	vpbroadcastd 0x0(%rip),%ymm9        # 330 <candidate_block+0x330>
 32e:	00 00 
 330:	c4 42 1d 40 f9       	vpmulld %ymm9,%ymm12,%ymm15
 335:	c4 41 0d fe ed       	vpaddd %ymm13,%ymm14,%ymm13
 33a:	c4 62 7d 58 25 00 00 	vpbroadcastd 0x0(%rip),%ymm12        # 343 <candidate_block+0x343>
 341:	00 00 
 343:	c4 41 15 fe ef       	vpaddd %ymm15,%ymm13,%ymm13
 348:	c4 41 15 fe ec       	vpaddd %ymm12,%ymm13,%ymm13
 34d:	c4 62 7d 58 35 00 00 	vpbroadcastd 0x0(%rip),%ymm14        # 356 <candidate_block+0x356>
 354:	00 00 
 356:	c4 c1 15 72 d5 08    	vpsrld $0x8,%ymm13,%ymm13
 35c:	c4 41 15 db ee       	vpand  %ymm14,%ymm13,%ymm13
 361:	c4 62 7d 58 3d 00 00 	vpbroadcastd 0x0(%rip),%ymm15        # 36a <candidate_block+0x36a>
 368:	00 00 
 36a:	c4 42 15 40 ef       	vpmulld %ymm15,%ymm13,%ymm13
 36f:	c4 e2 7d 58 05 00 00 	vpbroadcastd 0x0(%rip),%ymm0        # 378 <candidate_block+0x378>
 376:	00 00 
 378:	c5 15 fe e8          	vpaddd %ymm0,%ymm13,%ymm13
 37c:	c4 c1 15 72 e5 0e    	vpsrad $0xe,%ymm13,%ymm13
 382:	c4 e2 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm3        # 38b <candidate_block+0x38b>
 389:	00 00 
 38b:	c5 15 fe eb          	vpaddd %ymm3,%ymm13,%ymm13
 38f:	c4 c1 15 72 d5 07    	vpsrld $0x7,%ymm13,%ymm13
 395:	c4 c2 45 40 fb       	vpmulld %ymm11,%ymm7,%ymm7
 39a:	c4 42 3d 40 c1       	vpmulld %ymm9,%ymm8,%ymm8
 39f:	c5 ad fe ff          	vpaddd %ymm7,%ymm10,%ymm7
 3a3:	c4 41 3d fe c4       	vpaddd %ymm12,%ymm8,%ymm8
 3a8:	c5 bd fe ff          	vpaddd %ymm7,%ymm8,%ymm7
 3ac:	c5 c5 72 d7 08       	vpsrld $0x8,%ymm7,%ymm7
 3b1:	c5 8d db ff          	vpand  %ymm7,%ymm14,%ymm7
 3b5:	c4 c2 45 40 ff       	vpmulld %ymm15,%ymm7,%ymm7
 3ba:	c5 c5 fe c0          	vpaddd %ymm0,%ymm7,%ymm0
 3be:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 3c3:	c5 fd fe c3          	vpaddd %ymm3,%ymm0,%ymm0
 3c7:	c5 fd 72 d0 07       	vpsrld $0x7,%ymm0,%ymm0
 3cc:	c4 63 7d 39 eb 01    	vextracti128 $0x1,%ymm13,%xmm3
 3d2:	c4 e2 11 2b db       	vpackusdw %xmm3,%xmm13,%xmm3
 3d7:	c4 e3 7d 39 c7 01    	vextracti128 $0x1,%ymm0,%xmm7
 3dd:	c4 e2 79 2b c7       	vpackusdw %xmm7,%xmm0,%xmm0
 3e2:	c5 e1 67 c0          	vpackuswb %xmm0,%xmm3,%xmm0
 3e6:	c4 e2 79 00 05 00 00 	vpshufb 0x0(%rip),%xmm0,%xmm0        # 3ef <candidate_block+0x3ef>
 3ed:	00 00 
 3ef:	c5 fa 7f 02          	vmovdqu %xmm0,(%rdx)
 3f3:	c4 e2 25 40 44 24 d8 	vpmulld -0x28(%rsp),%ymm11,%ymm0
 3fa:	c4 e2 75 40 ce       	vpmulld %ymm6,%ymm1,%ymm1
 3ff:	c5 fd fe c1          	vpaddd %ymm1,%ymm0,%ymm0
 403:	c4 c2 55 40 c9       	vpmulld %ymm9,%ymm5,%ymm1
 408:	c5 9d fe c9          	vpaddd %ymm1,%ymm12,%ymm1
 40c:	c5 fd fe c9          	vpaddd %ymm1,%ymm0,%ymm1
 410:	e9 10 01 00 00       	jmp    525 <candidate_block+0x525>
 415:	c4 62 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm11        # 41e <candidate_block+0x41e>
 41c:	00 00 
 41e:	c4 c2 1d 40 c3       	vpmulld %ymm11,%ymm12,%ymm0
 423:	c4 62 7d 58 25 00 00 	vpbroadcastd 0x0(%rip),%ymm12        # 42c <candidate_block+0x42c>
 42a:	00 00 
 42c:	c4 c2 35 40 dc       	vpmulld %ymm12,%ymm9,%ymm3
 431:	c4 62 7d 58 0d 00 00 	vpbroadcastd 0x0(%rip),%ymm9        # 43a <candidate_block+0x43a>
 438:	00 00 
 43a:	c5 95 fe db          	vpaddd %ymm3,%ymm13,%ymm3
 43e:	c5 fd fe c3          	vpaddd %ymm3,%ymm0,%ymm0
 442:	c5 b5 fe c0          	vpaddd %ymm0,%ymm9,%ymm0
 446:	c4 e2 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm3        # 44f <candidate_block+0x44f>
 44d:	00 00 
 44f:	c5 fd 72 d0 08       	vpsrld $0x8,%ymm0,%ymm0
 454:	c5 fd db c3          	vpand  %ymm3,%ymm0,%ymm0
 458:	c4 62 7d 58 2d 00 00 	vpbroadcastd 0x0(%rip),%ymm13        # 461 <candidate_block+0x461>
 45f:	00 00 
 461:	c4 c2 7d 40 c5       	vpmulld %ymm13,%ymm0,%ymm0
 466:	c4 62 7d 58 35 00 00 	vpbroadcastd 0x0(%rip),%ymm14        # 46f <candidate_block+0x46f>
 46d:	00 00 
 46f:	c5 8d fe c0          	vpaddd %ymm0,%ymm14,%ymm0
 473:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 478:	c4 62 7d 58 3d 00 00 	vpbroadcastd 0x0(%rip),%ymm15        # 481 <candidate_block+0x481>
 47f:	00 00 
 481:	c5 85 fe c0          	vpaddd %ymm0,%ymm15,%ymm0
 485:	c5 fd 72 d0 07       	vpsrld $0x7,%ymm0,%ymm0
 48a:	c4 42 3d 40 c3       	vpmulld %ymm11,%ymm8,%ymm8
 48f:	c4 c2 45 40 fc       	vpmulld %ymm12,%ymm7,%ymm7
 494:	c4 41 3d fe c2       	vpaddd %ymm10,%ymm8,%ymm8
 499:	c5 b5 fe ff          	vpaddd %ymm7,%ymm9,%ymm7
 49d:	c5 bd fe ff          	vpaddd %ymm7,%ymm8,%ymm7
 4a1:	c5 c5 72 d7 08       	vpsrld $0x8,%ymm7,%ymm7
 4a6:	c5 c5 db db          	vpand  %ymm3,%ymm7,%ymm3
 4aa:	c4 c2 65 40 dd       	vpmulld %ymm13,%ymm3,%ymm3
 4af:	c5 8d fe db          	vpaddd %ymm3,%ymm14,%ymm3
 4b3:	c5 e5 72 e3 0e       	vpsrad $0xe,%ymm3,%ymm3
 4b8:	c5 85 fe db          	vpaddd %ymm3,%ymm15,%ymm3
 4bc:	c5 e5 72 d3 07       	vpsrld $0x7,%ymm3,%ymm3
 4c1:	c4 e3 7d 39 c7 01    	vextracti128 $0x1,%ymm0,%xmm7
 4c7:	c4 e2 79 2b c7       	vpackusdw %xmm7,%xmm0,%xmm0
 4cc:	c4 e3 7d 39 df 01    	vextracti128 $0x1,%ymm3,%xmm7
 4d2:	c4 e2 61 2b df       	vpackusdw %xmm7,%xmm3,%xmm3
 4d7:	c5 f9 67 c3          	vpackuswb %xmm3,%xmm0,%xmm0
 4db:	c4 e2 79 00 05 00 00 	vpshufb 0x0(%rip),%xmm0,%xmm0        # 4e4 <candidate_block+0x4e4>
 4e2:	00 00 
 4e4:	c5 fa 7f 02          	vmovdqu %xmm0,(%rdx)
 4e8:	c5 fd 6f fd          	vmovdqa %ymm5,%ymm7
 4ec:	41 83 f8 03          	cmp    $0x3,%r8d
 4f0:	74 06                	je     4f8 <candidate_block+0x4f8>
 4f2:	c5 fe 6f 7c 24 d8    	vmovdqu -0x28(%rsp),%ymm7
 4f8:	c4 c2 55 40 c3       	vpmulld %ymm11,%ymm5,%ymm0
 4fd:	c4 e2 75 40 ce       	vpmulld %ymm6,%ymm1,%ymm1
 502:	c4 c2 45 40 dc       	vpmulld %ymm12,%ymm7,%ymm3
 507:	c5 fd fe c3          	vpaddd %ymm3,%ymm0,%ymm0
 50b:	c5 b5 fe d8          	vpaddd %ymm0,%ymm9,%ymm3
 50f:	c5 fd 6f ec          	vmovdqa %ymm4,%ymm5
 513:	74 04                	je     519 <candidate_block+0x519>
 515:	c5 fd 6f ea          	vmovdqa %ymm2,%ymm5
 519:	c5 e5 fe c9          	vpaddd %ymm1,%ymm3,%ymm1
 51d:	c5 fd 6f d4          	vmovdqa %ymm4,%ymm2
 521:	c5 fd 6f e5          	vmovdqa %ymm5,%ymm4
 525:	c5 7e 6f 4c 24 a8    	vmovdqu -0x58(%rsp),%ymm9
 52b:	c4 e2 7d 58 05 00 00 	vpbroadcastd 0x0(%rip),%ymm0        # 534 <candidate_block+0x534>
 532:	00 00 
 534:	c5 f5 72 d1 08       	vpsrld $0x8,%ymm1,%ymm1
 539:	c5 f5 db c8          	vpand  %ymm0,%ymm1,%ymm1
 53d:	c4 e2 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm3        # 546 <candidate_block+0x546>
 544:	00 00 
 546:	c4 e2 75 40 cb       	vpmulld %ymm3,%ymm1,%ymm1
 54b:	c4 e2 7d 58 2d 00 00 	vpbroadcastd 0x0(%rip),%ymm5        # 554 <candidate_block+0x554>
 552:	00 00 
 554:	c5 f5 fe cd          	vpaddd %ymm5,%ymm1,%ymm1
 558:	c5 f5 72 e1 0e       	vpsrad $0xe,%ymm1,%ymm1
 55d:	c4 e2 7d 58 3d 00 00 	vpbroadcastd 0x0(%rip),%ymm7        # 566 <candidate_block+0x566>
 564:	00 00 
 566:	c5 f5 fe cf          	vpaddd %ymm7,%ymm1,%ymm1
 56a:	c5 f5 72 d1 07       	vpsrld $0x7,%ymm1,%ymm1
 56f:	c4 62 7d 58 05 00 00 	vpbroadcastd 0x0(%rip),%ymm8        # 578 <candidate_block+0x578>
 576:	00 00 
 578:	c4 c2 6d 40 d0       	vpmulld %ymm8,%ymm2,%ymm2
 57d:	c4 e2 35 40 f6       	vpmulld %ymm6,%ymm9,%ymm6
 582:	c5 ed fe d6          	vpaddd %ymm6,%ymm2,%ymm2
 586:	c4 e2 7d 58 35 00 00 	vpbroadcastd 0x0(%rip),%ymm6        # 58f <candidate_block+0x58f>
 58d:	00 00 
 58f:	c4 e2 5d 40 e6       	vpmulld %ymm6,%ymm4,%ymm4
 594:	c4 e2 7d 58 35 00 00 	vpbroadcastd 0x0(%rip),%ymm6        # 59d <candidate_block+0x59d>
 59b:	00 00 
 59d:	c5 dd fe e6          	vpaddd %ymm6,%ymm4,%ymm4
 5a1:	c5 ed fe d4          	vpaddd %ymm4,%ymm2,%ymm2
 5a5:	c5 ed 72 d2 08       	vpsrld $0x8,%ymm2,%ymm2
 5aa:	c5 ed db c0          	vpand  %ymm0,%ymm2,%ymm0
 5ae:	c4 e2 7d 40 c3       	vpmulld %ymm3,%ymm0,%ymm0
 5b3:	c5 fd fe c5          	vpaddd %ymm5,%ymm0,%ymm0
 5b7:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 5bc:	c5 fd fe c7          	vpaddd %ymm7,%ymm0,%ymm0
 5c0:	c5 fd 72 d0 07       	vpsrld $0x7,%ymm0,%ymm0
 5c5:	c4 e3 7d 39 ca 01    	vextracti128 $0x1,%ymm1,%xmm2
 5cb:	c4 e2 71 2b ca       	vpackusdw %xmm2,%xmm1,%xmm1
 5d0:	c4 e3 7d 39 c2 01    	vextracti128 $0x1,%ymm0,%xmm2
 5d6:	c4 e2 79 2b c2       	vpackusdw %xmm2,%xmm0,%xmm0
 5db:	c5 f1 67 c0          	vpackuswb %xmm0,%xmm1,%xmm0
 5df:	c4 e2 79 00 05 00 00 	vpshufb 0x0(%rip),%xmm0,%xmm0        # 5e8 <candidate_block+0x5e8>
 5e6:	00 00 
 5e8:	c5 fa 7f 04 0a       	vmovdqu %xmm0,(%rdx,%rcx,1)
 5ed:	c5 f8 77             	vzeroupper
 5f0:	c3                   	ret
