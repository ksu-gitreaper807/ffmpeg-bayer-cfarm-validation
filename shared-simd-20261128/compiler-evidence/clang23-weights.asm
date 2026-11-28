
/home/kushal/Documents/Codex/2026-11-08/i/outputs/bayer-gray/middle-ground/clang23-weights.o:     file format elf64-x86-64


Disassembly of section .text:

0000000000000000 <candidate_block>:
   0:	48 89 f0             	mov    %rsi,%rax
   3:	48 f7 d8             	neg    %rax
   6:	41 83 f8 01          	cmp    $0x1,%r8d
   a:	0f 8f 58 01 00 00    	jg     168 <candidate_block+0x168>
  10:	c4 e2 79 79 2d 00 00 	vpbroadcastw 0x0(%rip),%xmm5        # 19 <candidate_block+0x19>
  17:	00 00 
  19:	c5 d1 db 4c 07 ff    	vpand  -0x1(%rdi,%rax,1),%xmm5,%xmm1
  1f:	c5 fa 6f 74 07 01    	vmovdqu 0x1(%rdi,%rax,1),%xmm6
  25:	c5 c9 db d5          	vpand  %xmm5,%xmm6,%xmm2
  29:	c5 fa 6f 44 37 ff    	vmovdqu -0x1(%rdi,%rsi,1),%xmm0
  2f:	c5 fa 6f 5c 37 01    	vmovdqu 0x1(%rdi,%rsi,1),%xmm3
  35:	c5 f9 db e5          	vpand  %xmm5,%xmm0,%xmm4
  39:	c5 f1 fd e4          	vpaddw %xmm4,%xmm1,%xmm4
  3d:	c5 e1 db cd          	vpand  %xmm5,%xmm3,%xmm1
  41:	c5 f9 7f 4c 24 b8    	vmovdqa %xmm1,-0x48(%rsp)
  47:	c5 f1 fd d2          	vpaddw %xmm2,%xmm1,%xmm2
  4b:	c5 e9 fd d4          	vpaddw %xmm4,%xmm2,%xmm2
  4f:	c5 d1 db 24 07       	vpand  (%rdi,%rax,1),%xmm5,%xmm4
  54:	c5 d1 db 7f ff       	vpand  -0x1(%rdi),%xmm5,%xmm7
  59:	c5 a9 71 d2 02       	vpsrlw $0x2,%xmm2,%xmm10
  5e:	c5 c1 fd e4          	vpaddw %xmm4,%xmm7,%xmm4
  62:	c5 51 db 47 01       	vpand  0x1(%rdi),%xmm5,%xmm8
  67:	c4 c2 7d 33 f8       	vpmovzxwd %xmm8,%ymm7
  6c:	c5 51 db 0c 37       	vpand  (%rdi,%rsi,1),%xmm5,%xmm9
  71:	c4 c2 7d 33 d1       	vpmovzxwd %xmm9,%ymm2
  76:	c4 41 39 fd c1       	vpaddw %xmm9,%xmm8,%xmm8
  7b:	c5 b9 fd e4          	vpaddw %xmm4,%xmm8,%xmm4
  7f:	c5 d9 71 d4 02       	vpsrlw $0x2,%xmm4,%xmm4
  84:	c5 7a 6f 27          	vmovdqu (%rdi),%xmm12
  88:	c5 19 db c5          	vpand  %xmm5,%xmm12,%xmm8
  8c:	c4 42 7d 33 c8       	vpmovzxwd %xmm8,%ymm9
  91:	c5 61 db de          	vpand  %xmm6,%xmm3,%xmm11
  95:	c5 e1 ef f6          	vpxor  %xmm6,%xmm3,%xmm6
  99:	c5 c9 71 d6 01       	vpsrlw $0x1,%xmm6,%xmm6
  9e:	c5 79 6f 2d 00 00 00 	vmovdqa 0x0(%rip),%xmm13        # a6 <candidate_block+0xa6>
  a5:	00 
  a6:	c5 91 db f6          	vpand  %xmm6,%xmm13,%xmm6
  aa:	c5 a1 fc f6          	vpaddb %xmm6,%xmm11,%xmm6
  ae:	c5 79 6f 35 00 00 00 	vmovdqa 0x0(%rip),%xmm14        # b6 <candidate_block+0xb6>
  b5:	00 
  b6:	c5 09 db de          	vpand  %xmm6,%xmm14,%xmm11
  ba:	c5 d1 db 77 02       	vpand  0x2(%rdi),%xmm5,%xmm6
  bf:	c5 b9 fd f6          	vpaddw %xmm6,%xmm8,%xmm6
  c3:	c4 62 7d 33 fe       	vpmovzxwd %xmm6,%ymm15
  c8:	c4 c1 75 72 d7 01    	vpsrld $0x1,%ymm15,%ymm1
  ce:	c5 e1 db f0          	vpand  %xmm0,%xmm3,%xmm6
  d2:	c5 e1 ef c0          	vpxor  %xmm0,%xmm3,%xmm0
  d6:	c5 f9 71 d0 01       	vpsrlw $0x1,%xmm0,%xmm0
  db:	c5 91 db c0          	vpand  %xmm0,%xmm13,%xmm0
  df:	c5 c9 fc c0          	vpaddb %xmm0,%xmm6,%xmm0
  e3:	c5 89 db c0          	vpand  %xmm0,%xmm14,%xmm0
  e7:	c5 f9 7f 44 24 c8    	vmovdqa %xmm0,-0x38(%rsp)
  ed:	c5 fa 6f 04 77       	vmovdqu (%rdi,%rsi,2),%xmm0
  f2:	c5 f9 db dd          	vpand  %xmm5,%xmm0,%xmm3
  f6:	c4 62 7d 33 f3       	vpmovzxwd %xmm3,%ymm14
  fb:	c5 99 db d8          	vpand  %xmm0,%xmm12,%xmm3
  ff:	c5 99 ef c0          	vpxor  %xmm0,%xmm12,%xmm0
 103:	c5 f9 71 d0 01       	vpsrlw $0x1,%xmm0,%xmm0
 108:	c5 91 db c0          	vpand  %xmm0,%xmm13,%xmm0
 10c:	c5 e1 fc c0          	vpaddb %xmm0,%xmm3,%xmm0
 110:	c4 e2 79 00 05 00 00 	vpshufb 0x0(%rip),%xmm0,%xmm0        # 119 <candidate_block+0x119>
 117:	00 00 
 119:	c4 e2 7d 31 f0       	vpmovzxbd %xmm0,%ymm6
 11e:	c5 d1 db 44 37 02    	vpand  0x2(%rdi,%rsi,1),%xmm5,%xmm0
 124:	c5 d1 db 5c 77 01    	vpand  0x1(%rdi,%rsi,2),%xmm5,%xmm3
 12a:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
 12f:	c4 e2 7d 33 db       	vpmovzxwd %xmm3,%ymm3
 134:	c5 fd fe c3          	vpaddd %ymm3,%ymm0,%ymm0
 138:	c5 ed fe df          	vpaddd %ymm7,%ymm2,%ymm3
 13c:	c5 e5 fe c0          	vpaddd %ymm0,%ymm3,%ymm0
 140:	c5 fd 72 d0 02       	vpsrld $0x2,%ymm0,%ymm0
 145:	c5 fe 7f 44 24 d8    	vmovdqu %ymm0,-0x28(%rsp)
 14b:	c5 d1 db 44 77 02    	vpand  0x2(%rdi,%rsi,2),%xmm5,%xmm0
 151:	c4 e2 7d 33 c0       	vpmovzxwd %xmm0,%ymm0
 156:	c5 8d fe c0          	vpaddd %ymm0,%ymm14,%ymm0
 15a:	c5 85 fe c0          	vpaddd %ymm0,%ymm15,%ymm0
 15e:	c5 d5 72 d0 02       	vpsrld $0x2,%ymm0,%ymm5
 163:	e9 6d 01 00 00       	jmp    2d5 <candidate_block+0x2d5>
 168:	c5 fa 6f 04 07       	vmovdqu (%rdi,%rax,1),%xmm0
 16d:	c4 e2 79 79 2d 00 00 	vpbroadcastw 0x0(%rip),%xmm5        # 176 <candidate_block+0x176>
 174:	00 00 
 176:	c5 f9 db d5          	vpand  %xmm5,%xmm0,%xmm2
 17a:	c5 fa 6f 0c 37       	vmovdqu (%rdi,%rsi,1),%xmm1
 17f:	c5 fa 6f 5c 37 02    	vmovdqu 0x2(%rdi,%rsi,1),%xmm3
 185:	c5 f1 db e5          	vpand  %xmm5,%xmm1,%xmm4
 189:	c5 f9 7f 64 24 c8    	vmovdqa %xmm4,-0x38(%rsp)
 18f:	c5 59 fd ca          	vpaddw %xmm2,%xmm4,%xmm9
 193:	c5 f1 db f0          	vpand  %xmm0,%xmm1,%xmm6
 197:	c5 f1 ef c0          	vpxor  %xmm0,%xmm1,%xmm0
 19b:	c5 f9 71 d0 01       	vpsrlw $0x1,%xmm0,%xmm0
 1a0:	c5 f9 6f 15 00 00 00 	vmovdqa 0x0(%rip),%xmm2        # 1a8 <candidate_block+0x1a8>
 1a7:	00 
 1a8:	c5 f9 db c2          	vpand  %xmm2,%xmm0,%xmm0
 1ac:	c5 d1 db 27          	vpand  (%rdi),%xmm5,%xmm4
 1b0:	c5 c9 fc c0          	vpaddb %xmm0,%xmm6,%xmm0
 1b4:	c5 7a 6f 47 ff       	vmovdqu -0x1(%rdi),%xmm8
 1b9:	c5 fa 6f 77 01       	vmovdqu 0x1(%rdi),%xmm6
 1be:	c5 b9 db fe          	vpand  %xmm6,%xmm8,%xmm7
 1c2:	c5 39 ef d6          	vpxor  %xmm6,%xmm8,%xmm10
 1c6:	c4 c1 29 71 d2 01    	vpsrlw $0x1,%xmm10,%xmm10
 1cc:	c5 29 db d2          	vpand  %xmm2,%xmm10,%xmm10
 1d0:	c5 a9 fc ff          	vpaddb %xmm7,%xmm10,%xmm7
 1d4:	c5 51 db 54 07 02    	vpand  0x2(%rdi,%rax,1),%xmm5,%xmm10
 1da:	c5 61 db dd          	vpand  %xmm5,%xmm3,%xmm11
 1de:	c4 41 29 fd d3       	vpaddw %xmm11,%xmm10,%xmm10
 1e3:	c5 51 db 64 07 01    	vpand  0x1(%rdi,%rax,1),%xmm5,%xmm12
 1e9:	c5 51 db 6f 02       	vpand  0x2(%rdi),%xmm5,%xmm13
 1ee:	c4 41 31 fd da       	vpaddw %xmm10,%xmm9,%xmm11
 1f3:	c4 41 19 fd cd       	vpaddw %xmm13,%xmm12,%xmm9
 1f8:	c5 51 db 64 37 01    	vpand  0x1(%rdi,%rsi,1),%xmm5,%xmm12
 1fe:	c5 19 fd d4          	vpaddw %xmm4,%xmm12,%xmm10
 202:	c4 41 29 fd e9       	vpaddw %xmm9,%xmm10,%xmm13
 207:	c5 51 db 4c 37 ff    	vpand  -0x1(%rdi,%rsi,1),%xmm5,%xmm9
 20d:	c5 51 db 34 77       	vpand  (%rdi,%rsi,2),%xmm5,%xmm14
 212:	c4 41 31 fd ce       	vpaddw %xmm14,%xmm9,%xmm9
 217:	c4 41 29 fd f1       	vpaddw %xmm9,%xmm10,%xmm14
 21c:	c5 51 db 4c 77 ff    	vpand  -0x1(%rdi,%rsi,2),%xmm5,%xmm9
 222:	c5 7a 6f 7c 77 01    	vmovdqu 0x1(%rdi,%rsi,2),%xmm15
 228:	c5 01 db d5          	vpand  %xmm5,%xmm15,%xmm10
 22c:	c4 41 31 fd ca       	vpaddw %xmm10,%xmm9,%xmm9
 231:	c5 39 db c5          	vpand  %xmm5,%xmm8,%xmm8
 235:	c5 c9 db ed          	vpand  %xmm5,%xmm6,%xmm5
 239:	c5 39 fd c5          	vpaddw %xmm5,%xmm8,%xmm8
 23d:	c4 41 31 fd c0       	vpaddw %xmm8,%xmm9,%xmm8
 242:	c5 61 db c9          	vpand  %xmm1,%xmm3,%xmm9
 246:	c5 e1 ef c9          	vpxor  %xmm1,%xmm3,%xmm1
 24a:	c5 f1 71 d1 01       	vpsrlw $0x1,%xmm1,%xmm1
 24f:	c5 f1 db ca          	vpand  %xmm2,%xmm1,%xmm1
 253:	c5 b1 fc c9          	vpaddb %xmm1,%xmm9,%xmm1
 257:	c5 f9 6f 1d 00 00 00 	vmovdqa 0x0(%rip),%xmm3        # 25f <candidate_block+0x25f>
 25e:	00 
 25f:	c5 79 db d3          	vpand  %xmm3,%xmm0,%xmm10
 263:	c5 f1 db c3          	vpand  %xmm3,%xmm1,%xmm0
 267:	c5 f9 7f 44 24 b8    	vmovdqa %xmm0,-0x48(%rsp)
 26d:	c5 81 db c6          	vpand  %xmm6,%xmm15,%xmm0
 271:	c5 81 ef ce          	vpxor  %xmm6,%xmm15,%xmm1
 275:	c5 f1 71 d1 01       	vpsrlw $0x1,%xmm1,%xmm1
 27a:	c5 f1 db ca          	vpand  %xmm2,%xmm1,%xmm1
 27e:	c5 f9 fc c1          	vpaddb %xmm1,%xmm0,%xmm0
 282:	c5 fa 7e 0d 00 00 00 	vmovq  0x0(%rip),%xmm1        # 28a <candidate_block+0x28a>
 289:	00 
 28a:	c4 e2 41 00 d1       	vpshufb %xmm1,%xmm7,%xmm2
 28f:	c4 e2 79 00 c1       	vpshufb %xmm1,%xmm0,%xmm0
 294:	c4 e2 7d 33 cd       	vpmovzxwd %xmm5,%ymm1
 299:	c4 62 7d 31 ca       	vpmovzxbd %xmm2,%ymm9
 29e:	c4 c1 21 71 d3 02    	vpsrlw $0x2,%xmm11,%xmm11
 2a4:	c4 c2 7d 33 d4       	vpmovzxwd %xmm12,%ymm2
 2a9:	c5 fe 7f 54 24 d8    	vmovdqu %ymm2,-0x28(%rsp)
 2af:	c4 c1 69 71 d5 02    	vpsrlw $0x2,%xmm13,%xmm2
 2b5:	c4 e2 7d 33 fa       	vpmovzxwd %xmm2,%ymm7
 2ba:	c4 c1 69 71 d6 02    	vpsrlw $0x2,%xmm14,%xmm2
 2c0:	c4 e2 7d 33 d2       	vpmovzxwd %xmm2,%ymm2
 2c5:	c4 c1 51 71 d0 02    	vpsrlw $0x2,%xmm8,%xmm5
 2cb:	c4 e2 7d 33 f5       	vpmovzxwd %xmm5,%ymm6
 2d0:	c4 e2 7d 31 e8       	vpmovzxbd %xmm0,%ymm5
 2d5:	c4 e2 7d 33 c4       	vpmovzxwd %xmm4,%ymm0
 2da:	c4 42 7d 33 c2       	vpmovzxwd %xmm10,%ymm8
 2df:	45 85 c0             	test   %r8d,%r8d
 2e2:	0f 94 c0             	sete   %al
 2e5:	41 83 f8 03          	cmp    $0x3,%r8d
 2e9:	40 0f 94 c6          	sete   %sil
 2ed:	40 08 c6             	or     %al,%sil
 2f0:	b8 de 20 00 00       	mov    $0x20de,%eax
 2f5:	be 88 0c 00 00       	mov    $0xc88,%esi
 2fa:	bf 88 0c 00 00       	mov    $0xc88,%edi
 2ff:	0f 45 f8             	cmovne %eax,%edi
 302:	0f 45 c6             	cmovne %esi,%eax
 305:	c4 42 7d 33 f3       	vpmovzxwd %xmm11,%ymm14
 30a:	c5 f9 6e e0          	vmovd  %eax,%xmm4
 30e:	c4 62 7d 58 d4       	vpbroadcastd %xmm4,%ymm10
 313:	c5 f9 6e e7          	vmovd  %edi,%xmm4
 317:	c4 e2 7d 58 e4       	vpbroadcastd %xmm4,%ymm4
 31c:	c4 42 2d 40 c0       	vpmulld %ymm8,%ymm10,%ymm8
 321:	c4 62 7d 58 1d 00 00 	vpbroadcastd 0x0(%rip),%ymm11        # 32a <candidate_block+0x32a>
 328:	00 00 
 32a:	c4 c2 7d 40 c3       	vpmulld %ymm11,%ymm0,%ymm0
 32f:	c4 62 35 40 cc       	vpmulld %ymm4,%ymm9,%ymm9
 334:	c5 b5 fe c0          	vpaddd %ymm0,%ymm9,%ymm0
 338:	c5 bd fe c0          	vpaddd %ymm0,%ymm8,%ymm0
 33c:	c4 62 7d 58 2d 00 00 	vpbroadcastd 0x0(%rip),%ymm13        # 345 <candidate_block+0x345>
 343:	00 00 
 345:	c5 95 fe c0          	vpaddd %ymm0,%ymm13,%ymm0
 349:	c5 fd 72 d0 08       	vpsrld $0x8,%ymm0,%ymm0
 34e:	c4 62 7d 58 0d 00 00 	vpbroadcastd 0x0(%rip),%ymm9        # 357 <candidate_block+0x357>
 355:	00 00 
 357:	c4 62 7d 58 25 00 00 	vpbroadcastd 0x0(%rip),%ymm12        # 360 <candidate_block+0x360>
 35e:	00 00 
 360:	c5 b5 db c0          	vpand  %ymm0,%ymm9,%ymm0
 364:	c4 c2 7d 3b c4       	vpminud %ymm12,%ymm0,%ymm0
 369:	c4 42 2d 40 c6       	vpmulld %ymm14,%ymm10,%ymm8
 36e:	c4 c2 45 40 fb       	vpmulld %ymm11,%ymm7,%ymm7
 373:	c5 bd fe ff          	vpaddd %ymm7,%ymm8,%ymm7
 377:	c4 62 7d 58 35 00 00 	vpbroadcastd 0x0(%rip),%ymm14        # 380 <candidate_block+0x380>
 37e:	00 00 
 380:	c4 e2 75 40 cc       	vpmulld %ymm4,%ymm1,%ymm1
 385:	c5 95 fe c9          	vpaddd %ymm1,%ymm13,%ymm1
 389:	c5 c5 fe c9          	vpaddd %ymm1,%ymm7,%ymm1
 38d:	c4 62 7d 58 3d 00 00 	vpbroadcastd 0x0(%rip),%ymm15        # 396 <candidate_block+0x396>
 394:	00 00 
 396:	c4 c2 7d 40 c6       	vpmulld %ymm14,%ymm0,%ymm0
 39b:	c5 85 fe c0          	vpaddd %ymm0,%ymm15,%ymm0
 39f:	c4 62 7d 58 05 00 00 	vpbroadcastd 0x0(%rip),%ymm8        # 3a8 <candidate_block+0x3a8>
 3a6:	00 00 
 3a8:	c5 fd 72 e0 0e       	vpsrad $0xe,%ymm0,%ymm0
 3ad:	c5 bd fe c0          	vpaddd %ymm0,%ymm8,%ymm0
 3b1:	c4 e2 7d 58 3d 00 00 	vpbroadcastd 0x0(%rip),%ymm7        # 3ba <candidate_block+0x3ba>
 3b8:	00 00 
 3ba:	c5 fd 72 d0 07       	vpsrld $0x7,%ymm0,%ymm0
 3bf:	c4 e2 7d 3b c7       	vpminud %ymm7,%ymm0,%ymm0
 3c4:	c4 e3 7d 39 c3 01    	vextracti128 $0x1,%ymm0,%xmm3
 3ca:	c4 e2 79 2b c3       	vpackusdw %xmm3,%xmm0,%xmm0
 3cf:	c5 f5 72 d1 08       	vpsrld $0x8,%ymm1,%ymm1
 3d4:	c5 b5 db c9          	vpand  %ymm1,%ymm9,%ymm1
 3d8:	c4 c2 75 3b cc       	vpminud %ymm12,%ymm1,%ymm1
 3dd:	c4 c2 75 40 ce       	vpmulld %ymm14,%ymm1,%ymm1
 3e2:	c5 85 fe c9          	vpaddd %ymm1,%ymm15,%ymm1
 3e6:	c5 f5 72 e1 0e       	vpsrad $0xe,%ymm1,%ymm1
 3eb:	c5 bd fe c9          	vpaddd %ymm1,%ymm8,%ymm1
 3ef:	c5 f5 72 d1 07       	vpsrld $0x7,%ymm1,%ymm1
 3f4:	c4 e2 75 3b cf       	vpminud %ymm7,%ymm1,%ymm1
 3f9:	c4 e3 7d 39 cb 01    	vextracti128 $0x1,%ymm1,%xmm3
 3ff:	c4 e2 71 2b cb       	vpackusdw %xmm3,%xmm1,%xmm1
 404:	c5 f9 67 c9          	vpackuswb %xmm1,%xmm0,%xmm1
 408:	c5 f9 6f 05 00 00 00 	vmovdqa 0x0(%rip),%xmm0        # 410 <candidate_block+0x410>
 40f:	00 
 410:	c4 e2 71 00 c8       	vpshufb %xmm0,%xmm1,%xmm1
 415:	c5 fa 7f 0a          	vmovdqu %xmm1,(%rdx)
 419:	c4 e2 7d 33 4c 24 c8 	vpmovzxwd -0x38(%rsp),%ymm1
 420:	c4 e2 2d 40 c9       	vpmulld %ymm1,%ymm10,%ymm1
 425:	c4 c2 6d 40 d3       	vpmulld %ymm11,%ymm2,%ymm2
 42a:	c5 f5 fe ca          	vpaddd %ymm2,%ymm1,%ymm1
 42e:	c4 e2 4d 40 d4       	vpmulld %ymm4,%ymm6,%ymm2
 433:	c5 95 fe d2          	vpaddd %ymm2,%ymm13,%ymm2
 437:	c5 f5 fe ca          	vpaddd %ymm2,%ymm1,%ymm1
 43b:	c4 e2 7d 33 54 24 b8 	vpmovzxwd -0x48(%rsp),%ymm2
 442:	c4 e2 2d 40 d2       	vpmulld %ymm2,%ymm10,%ymm2
 447:	c4 e2 25 40 5c 24 d8 	vpmulld -0x28(%rsp),%ymm11,%ymm3
 44e:	c5 ed fe d3          	vpaddd %ymm3,%ymm2,%ymm2
 452:	c4 e2 55 40 dc       	vpmulld %ymm4,%ymm5,%ymm3
 457:	c5 95 fe db          	vpaddd %ymm3,%ymm13,%ymm3
 45b:	c5 ed fe d3          	vpaddd %ymm3,%ymm2,%ymm2
 45f:	c5 f5 72 d1 08       	vpsrld $0x8,%ymm1,%ymm1
 464:	c5 b5 db c9          	vpand  %ymm1,%ymm9,%ymm1
 468:	c5 ed 72 d2 08       	vpsrld $0x8,%ymm2,%ymm2
 46d:	c5 b5 db d2          	vpand  %ymm2,%ymm9,%ymm2
 471:	c4 c2 75 3b cc       	vpminud %ymm12,%ymm1,%ymm1
 476:	c4 c2 6d 3b d4       	vpminud %ymm12,%ymm2,%ymm2
 47b:	c4 c2 75 40 ce       	vpmulld %ymm14,%ymm1,%ymm1
 480:	c4 c2 6d 40 d6       	vpmulld %ymm14,%ymm2,%ymm2
 485:	c5 85 fe c9          	vpaddd %ymm1,%ymm15,%ymm1
 489:	c5 85 fe d2          	vpaddd %ymm2,%ymm15,%ymm2
 48d:	c5 f5 72 e1 0e       	vpsrad $0xe,%ymm1,%ymm1
 492:	c5 bd fe c9          	vpaddd %ymm1,%ymm8,%ymm1
 496:	c5 ed 72 e2 0e       	vpsrad $0xe,%ymm2,%ymm2
 49b:	c5 bd fe d2          	vpaddd %ymm2,%ymm8,%ymm2
 49f:	c5 ed 72 e2 07       	vpsrad $0x7,%ymm2,%ymm2
 4a4:	c5 e1 ef db          	vpxor  %xmm3,%xmm3,%xmm3
 4a8:	c4 e2 6d 3d d3       	vpmaxsd %ymm3,%ymm2,%ymm2
 4ad:	c5 f5 72 d1 07       	vpsrld $0x7,%ymm1,%ymm1
 4b2:	c4 e2 75 3b cf       	vpminud %ymm7,%ymm1,%ymm1
 4b7:	c4 e2 6d 39 d7       	vpminsd %ymm7,%ymm2,%ymm2
 4bc:	c4 e3 7d 39 cb 01    	vextracti128 $0x1,%ymm1,%xmm3
 4c2:	c4 e2 71 2b cb       	vpackusdw %xmm3,%xmm1,%xmm1
 4c7:	c4 e3 7d 39 d3 01    	vextracti128 $0x1,%ymm2,%xmm3
 4cd:	c4 e2 69 2b d3       	vpackusdw %xmm3,%xmm2,%xmm2
 4d2:	c5 f1 67 ca          	vpackuswb %xmm2,%xmm1,%xmm1
 4d6:	c4 e2 71 00 c0       	vpshufb %xmm0,%xmm1,%xmm0
 4db:	c5 fa 7f 04 0a       	vmovdqu %xmm0,(%rdx,%rcx,1)
 4e0:	c5 f8 77             	vzeroupper
 4e3:	c3                   	ret
